package com.seatbelt.impact;

import android.content.Context;
import android.content.Intent;
import android.content.SharedPreferences;
import android.os.Handler;
import android.util.Log;

import androidx.annotation.NonNull;
import androidx.core.app.JobIntentService;

import java.util.Collections;
import java.util.LinkedList;
import java.util.List;
import java.util.concurrent.CountDownLatch;
import java.util.concurrent.atomic.AtomicBoolean;

import io.flutter.plugin.common.MethodChannel;
import io.flutter.plugin.common.PluginRegistry;
import io.flutter.view.FlutterCallbackInformation;
import io.flutter.view.FlutterMain;
import io.flutter.view.FlutterNativeView;
import io.flutter.view.FlutterRunArguments;


public class ImpactService extends JobIntentService {

    // TODO(mattcarroll): tags should be private. Make private if no public usage.
    public static final String TAG = "ImpactService";
    private static final String CALLBACK_HANDLE_KEY = "callback_handle";
    private static final String PERSISTENT_ALARMS_SET_KEY = "persistent_alarm_ids";
    private static final String SHARED_PREFERENCES_KEY = "com.seatbelt.impact";
    private static final int JOB_ID = 1984; // Random job ID.
    private static final Object sPersistentAlarmsLock = new Object();

    // TODO(mattcarroll): make sIsIsolateRunning per-instance, not static.
    private static AtomicBoolean sIsIsolateRunning = new AtomicBoolean(false);

    // TODO(mattcarroll): make sAlarmQueue per-instance, not static.
    private static List<Intent> sAlarmQueue = Collections.synchronizedList(new LinkedList<Intent>());

    /** Background Dart execution context. */
    private static FlutterNativeView sBackgroundFlutterView;

    /**
     * The {@link MethodChannel} that connects the Android side of this plugin with the background
     * Dart isolate that was created by this plugin.
     */
    private static MethodChannel sBackgroundChannel;

    private static PluginRegistry.PluginRegistrantCallback sPluginRegistrantCallback;

    @Override
    protected void onHandleWork(@NonNull final Intent intent) {
// There were no pre-existing callback requests. Execute the callback
        // specified by the incoming intent.
        final CountDownLatch latch = new CountDownLatch(1);
        new Handler(getMainLooper())
                .post(
                        new Runnable() {
                            @Override
                            public void run() {
                                executeDartCallbackInBackgroundIsolate(intent, latch);
                            }
                        });

        try {
            latch.await();
        } catch (InterruptedException ex) {
            Log.i(TAG, "Exception waiting to execute Dart callback", ex);
        }
    }

    /**
     * Starts running a background Dart isolate within a new {@link FlutterNativeView}.
     *
     * <p>The isolate is configured as follows:
     *
     * <ul>
     *   <li>Bundle Path: {@code FlutterMain.findAppBundlePath(context)}.
     *   <li>Entrypoint: The Dart method represented by {@code callbackHandle}.
     *   <li>Run args: none.
     * </ul>
     *
     * <p>Preconditions:
     *
     * <ul>
     *   <li>The given {@code callbackHandle} must correspond to a registered Dart callback. If the
     *       handle does not resolve to a Dart callback then this method does nothing.
     *   <li>A static {@link #sPluginRegistrantCallback} must exist, otherwise a {@link
     *       PluginRegistrantException} will be thrown.
     * </ul>
     */
    public static void startBackgroundIsolate(Context context, long callbackHandle) {
        // TODO(mattcarroll): re-arrange order of operations. The order is strange - there are 3
        // conditions that must be met for this method to do anything but they're split up for no
        // apparent reason. Do the qualification checks first, then execute the method's logic.
        FlutterMain.ensureInitializationComplete(context, null);
        String mAppBundlePath = FlutterMain.findAppBundlePath(context);
        FlutterCallbackInformation flutterCallback =
                FlutterCallbackInformation.lookupCallbackInformation(callbackHandle);
        if (flutterCallback == null) {
            Log.e(TAG, "Fatal: failed to find callback");
            return;
        }

        // Note that we're passing `true` as the second argument to our
        // FlutterNativeView constructor. This specifies the FlutterNativeView
        // as a background view and does not create a drawing surface.
        sBackgroundFlutterView = new FlutterNativeView(context, true);
        if (mAppBundlePath != null && !sIsIsolateRunning.get()) {
            if (sPluginRegistrantCallback == null) {
                throw new PluginRegistrantException();
            }
            Log.i(TAG, "Starting AlarmService...");
            FlutterRunArguments args = new FlutterRunArguments();
            args.bundlePath = mAppBundlePath;
            args.entrypoint = flutterCallback.callbackName;
            args.libraryPath = flutterCallback.callbackLibraryPath;
            sBackgroundFlutterView.runFromBundle(args);
            sPluginRegistrantCallback.registerWith(sBackgroundFlutterView.getPluginRegistry());
        }
    }

    /**
     * Sets the {@link MethodChannel} that is used to communicate with Dart callbacks that are invoked
     * in the background by the android_alarm_manager plugin.
     */
    public static void setBackgroundChannel(MethodChannel channel) {
        sBackgroundChannel = channel;
    }

    /**
     * Sets the Dart callback handle for the Dart method that is responsible for initializing the
     * background Dart isolate, preparing it to receive Dart callback tasks requests.
     */
    public static void setCallbackDispatcher(Context context, long callbackHandle) {
        SharedPreferences prefs = context.getSharedPreferences(SHARED_PREFERENCES_KEY, 0);
        prefs.edit().putLong(CALLBACK_HANDLE_KEY, callbackHandle).apply();
    }

    public static boolean setBackgroundFlutterView(FlutterNativeView view) {
        if (sBackgroundFlutterView != null && sBackgroundFlutterView != view) {
            Log.i(TAG, "setBackgroundFlutterView tried to overwrite an existing FlutterNativeView");
            return false;
        }
        sBackgroundFlutterView = view;
        return true;
    }

    public static void setPluginRegistrant(PluginRegistry.PluginRegistrantCallback callback) {
        sPluginRegistrantCallback = callback;
    }

    /**
     * Executes the desired Dart callback in a background Dart isolate.
     *
     * <p>The given {@code intent} should contain a {@code long} extra called "callbackHandle", which
     * corresponds to a callback registered with the Dart VM.
     */
    private static void executeDartCallbackInBackgroundIsolate(
            Intent intent, final CountDownLatch latch) {
        // Grab the handle for the callback associated with this alarm. Pay close
        // attention to the type of the callback handle as storing this value in a
        // variable of the wrong size will cause the callback lookup to fail.
        long callbackHandle = intent.getLongExtra("callbackHandle", 0);
        if (sBackgroundChannel == null) {
            Log.e(
                    TAG,
                    "setBackgroundChannel was not called before alarms were scheduled." + " Bailing out.");
            return;
        }

        // If another thread is waiting, then wake that thread when the callback returns a result.
        MethodChannel.Result result = null;
        if (latch != null) {
            result =
                    new MethodChannel.Result() {
                        @Override
                        public void success(Object result) {
                            latch.countDown();
                        }

                        @Override
                        public void error(String errorCode, String errorMessage, Object errorDetails) {
                            latch.countDown();
                        }

                        @Override
                        public void notImplemented() {
                            latch.countDown();
                        }
                    };
        }

        // Handle the alarm event in Dart. Note that for this plugin, we don't
        // care about the method name as we simply lookup and invoke the callback
        // provided.
        // TODO(mattcarroll): consider giving a method name anyway for the purpose of developer discoverability
        //                    when reading the source code. Especially on the Dart side.
        sBackgroundChannel.invokeMethod(
                "", new Object[] {callbackHandle, intent.getIntExtra("id", -1)}, result);
    }

    @Override
    public void onCreate() {
        super.onCreate();

        Context context = getApplicationContext();
        FlutterMain.ensureInitializationComplete(context, null);

        if (!sIsIsolateRunning.get()) {
            SharedPreferences p = context.getSharedPreferences(SHARED_PREFERENCES_KEY, 0);
            long callbackHandle = p.getLong(CALLBACK_HANDLE_KEY, 0);
            startBackgroundIsolate(context, callbackHandle);
        }
    }

    // Schedule the alarm to be handled by the AlarmService.
    public static void enqueueProcessing(Context context, Intent alarmContext) {
        enqueueWork(context, ImpactService.class, JOB_ID, alarmContext);
    }
}
