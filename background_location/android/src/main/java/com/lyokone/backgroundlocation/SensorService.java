package com.lyokone.backgroundlocation;

import android.app.IntentService;
import android.app.PendingIntent;
import android.content.Context;
import android.content.Intent;
import android.hardware.Sensor;
import android.hardware.SensorEvent;
import android.hardware.SensorEventListener;
import android.hardware.SensorManager;
import android.location.Location;
import android.os.Build;
import android.util.Log;

import androidx.annotation.Nullable;
import androidx.annotation.RequiresApi;

import java.util.ArrayList;
import java.util.List;

import static android.os.SystemClock.elapsedRealtime;
import static android.os.SystemClock.elapsedRealtimeNanos;

public class SensorService extends IntentService implements SensorEventListener {

    private static SensorManager sensorManager;
    private static Sensor sensor;
    private static Context mContext;
    private static List<Location> locations = new ArrayList<>();
    private static double highestSpeed = 0.0;


    public SensorService(){
        super("Sensor");
    }

    public static void initialize(Context _mContext, SensorManager _sensorManager, Sensor _sensor){
        mContext = _mContext;
        sensor = _sensor;
        sensorManager = _sensorManager;
    }

    @RequiresApi(api = Build.VERSION_CODES.JELLY_BEAN_MR1)
    public static void updateLocations(List<Location> _locations){
        highestSpeed = 0;
        List<Location> newLocations = new ArrayList<>();
        for (Location location: _locations){
//            long elapsed = elapsedRealtimeNanos()/1000000;
//            long locationElapsed = location.getElapsedRealtimeNanos()/1000000;
//            long diff = elapsed - locationElapsed;
            if(elapsedRealtimeNanos() - location.getElapsedRealtimeNanos() < 30e9){

                newLocations.add(location);
                if(location.getSpeed() > highestSpeed){
                    highestSpeed = location.getSpeed();
                }
            }
        }
        for(Location location: locations){
            if(elapsedRealtimeNanos() - location.getElapsedRealtimeNanos() < 30e9){
                newLocations.add(location);
                if(location.getSpeed() > highestSpeed){
                    highestSpeed = location.getSpeed();
                }
            }
        }


        highestSpeed = 3.6 * highestSpeed;

        locations = newLocations;
    }

    @Override
    protected void onHandleIntent(@Nullable Intent intent) {

        sensorManager.registerListener(this, sensor, SensorManager.SENSOR_DELAY_NORMAL);
    }

    @Override
    public void onSensorChanged(SensorEvent sensorEvent) {
        Intent intent = new Intent(mContext, BackgroundLocationBroadcastReceiver.class);
        intent.setAction(BackgroundLocationBroadcastReceiver.ACTION_PROCESS_SENSOR_UPDATES);
        intent.putExtra("sensor_update", sensorEvent.values);
        intent.putExtra("speed", highestSpeed);

        sendBroadcast(intent);
    }

    @Override
    public void onAccuracyChanged(Sensor sensor, int i) {

    }


}
