package com.lyokone.backgroundlocation;

import android.app.Notification;
import android.app.NotificationChannel;
import android.app.NotificationManager;
import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.graphics.Color;
import android.location.Location;
import android.os.Build;
import android.util.Log;

import androidx.annotation.RequiresApi;
import androidx.core.app.NotificationCompat;

import io.flutter.view.FlutterMain;
import com.google.android.gms.location.LocationResult;

import java.util.List;

public class BackgroundLocationBroadcastReceiver extends BroadcastReceiver {
    private static final String TAG = "BackgroundLocatReceiver";

    static final String ACTION_PROCESS_UPDATES = "com.lyokone.backgroundlocation.BackgroundLocationBroadcastReceiver.ACTION_PROCESS_UPDATES";

    static final String ACTION_PROCESS_SENSOR_UPDATES = "com.lyokone.backgroundlocation.BackgroundLocationBroadcastReceiver.ACTION_PROCESS_SENSOR_UPDATES";

    @RequiresApi(api = Build.VERSION_CODES.JELLY_BEAN_MR1)
    @Override
    public void onReceive(Context context, Intent intent) {
        FlutterMain.ensureInitializationComplete(context, null);
        if (intent != null) {
            final String action = intent.getAction();
            if (ACTION_PROCESS_UPDATES.equals(action)) {
                // long handlerRaw = intent.getLongExtra(BackgroundLocationPlugin.HANDLER_KEY, 0L);
                LocationResult result = LocationResult.extractResult(intent);
                if (result != null) {
                    List<Location> locations = result.getLocations();
                    SensorService.updateLocations(locations);
                    HeadlessPlugin headLess = new HeadlessPlugin(context, false);
                    headLess.handleNewBackgroundLocations(context, locations);
                    Log.i(TAG, locations.toString());
                }
                //notification(context);
            }else{
                float[] result = intent.getFloatArrayExtra("sensor_update");
                double speed = intent.getDoubleExtra("speed", 0);
                //notification(context, "Sensor update", String.valueOf(result[0]));
                if (result != null) {
                    HeadlessPlugin headLess = new HeadlessPlugin(context, true);
                    headLess.handleNewBackgroundSensor(context, result, speed);
                }
            }
        }
    }

    public void notification(Context context, String title, String description){
        NotificationManager notificationManager = (NotificationManager) context.getSystemService(Context.NOTIFICATION_SERVICE);
        String NOTIFICATION_CHANNEL_ID = "my_channel_id_01";

        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
            NotificationChannel notificationChannel = new NotificationChannel(NOTIFICATION_CHANNEL_ID, "My Notifications", NotificationManager.IMPORTANCE_MAX);

            // Configure the notification channel.
            notificationChannel.setDescription("Channel description");
            notificationChannel.enableLights(true);
            notificationChannel.setLightColor(Color.RED);
            notificationChannel.setVibrationPattern(new long[]{0, 1000, 500, 1000});
            notificationChannel.enableVibration(true);
            notificationManager.createNotificationChannel(notificationChannel);
        }


        NotificationCompat.Builder notificationBuilder = new NotificationCompat.Builder(context, NOTIFICATION_CHANNEL_ID);

        notificationBuilder.setAutoCancel(true)
                .setDefaults(Notification.DEFAULT_ALL)
                .setWhen(System.currentTimeMillis())
                //.setSmallIcon(R.drawable.ic_launcher)
                .setTicker("Hearty365")
                //     .setPriority(Notification.PRIORITY_MAX)
                .setContentTitle(title)
                .setContentText(description)
                .setContentInfo("Info");

        notificationManager.notify(/*notification id*/1, notificationBuilder.build());
    }
}