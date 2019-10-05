package com.seatbelt.impact;

import android.content.Context;

import org.json.JSONArray;
import org.json.JSONException;

import io.flutter.plugin.common.JSONMethodCodec;
import io.flutter.plugin.common.MethodCall;
import io.flutter.plugin.common.MethodChannel;
import io.flutter.plugin.common.MethodChannel.MethodCallHandler;
import io.flutter.plugin.common.MethodChannel.Result;
import io.flutter.plugin.common.PluginRegistry;
import io.flutter.plugin.common.PluginRegistry.Registrar;
import io.flutter.view.FlutterNativeView;

/** ImpactPlugin */
public class ImpactPlugin implements MethodCallHandler, PluginRegistry.ViewDestroyListener {
  /** Plugin registration. */
  public static void registerWith(Registrar registrar) {
    final MethodChannel channel = new MethodChannel(registrar.messenger(), "plugins.seatbelt.com/impact", JSONMethodCodec.INSTANCE);
    ImpactPlugin plugin = new ImpactPlugin(registrar.context());
    channel.setMethodCallHandler(plugin);

    final MethodChannel backgroundCallbackChannel =
            new MethodChannel(
                    registrar.messenger(),
                    "plugins.seatbelt.com/impact",
                    JSONMethodCodec.INSTANCE);
    backgroundCallbackChannel.setMethodCallHandler(plugin);
    registrar.addViewDestroyListener(plugin);
    ImpactService.setBackgroundChannel(backgroundCallbackChannel);
  }

  private Context mContext;

  private ImpactPlugin(Context context) {
    this.mContext = context;
  }

  @Override
  public void onMethodCall(MethodCall call, Result result) {
    String method = call.method;
    Object arguments = call.arguments;
    result.error("ImpactPlugin", method, null);
    try {
      if (method.equals("ImpactService.start")) {
        // This message is sent when the Dart side of this plugin is told to initialize.
        long callbackHandle = ((JSONArray) arguments).getLong(0);
        // In response, this (native) side of the plugin needs to spin up a background
        // Dart isolate by using the given callbackHandle, and then setup a background
        // method channel to communicate with the new background isolate. Once completed,
        // this onMethodCall() method will receive messages from both the primary and background
        // method channels.
        ImpactService.setCallbackDispatcher(mContext, callbackHandle);
        ImpactService.startBackgroundIsolate(mContext, callbackHandle);
        result.success(true);
      } else if (method.equals("ImpactService.initialized")) {
        // This message is sent by the background method channel as soon as the background isolate
        // is running. From this point forward, the Android side of this plugin can send
        // callback handles through the background method channel, and the Dart side will execute
        // the Dart methods corresponding to those callback handles.
        //ImpactService.onInitialized();
        result.success(true);
      } else {
        result.notImplemented();
      }
    } catch (JSONException e) {
      result.error("error", "JSON error: " + e.getMessage(), null);
    } catch (PluginRegistrantException e) {
      result.error("error", "AlarmManager error: " + e.getMessage(), null);
    }
  }

  @Override
  public boolean onViewDestroy(FlutterNativeView flutterNativeView) {
    return ImpactService.setBackgroundFlutterView(flutterNativeView);
  }
}
