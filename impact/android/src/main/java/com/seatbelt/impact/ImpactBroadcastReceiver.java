package com.seatbelt.impact;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;

public class ImpactBroadcastReceiver extends BroadcastReceiver {

    /**
     * Invoked by the OS when a timer goes off.
     *
     * <p>The associated timer was registered in {@link ImpactService}.
     *
     * <p>In Android, timer notifications require a {@link BroadcastReceiver} as the artifact that is
     * notified when the timer goes off. As a result, this method is kept simple, immediately
     * offloading any work to {@link ImpactService#enqueueProcessing(Context, Intent)}.
     *
     * <p>This method is the beginning of an execution path that will eventually execute a desired
     * Dart callback function, as registed by the Dart side of the android_alarm_manager plugin.
     * However, there may be asynchronous gaps between {@code onReceive()} and the eventual invocation
     * of the Dart callback because {@link ImpactService} may need to spin up a Flutter execution
     * context before the callback can be invoked.
     */
    @Override
    public void onReceive(Context context, Intent intent) {
        ImpactService.enqueueProcessing(context, intent);
    }
}
