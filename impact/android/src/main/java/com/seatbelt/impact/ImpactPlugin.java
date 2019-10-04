package com.seatbelt.impact;

import android.content.Context;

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
    final MethodChannel channel = new MethodChannel(registrar.messenger(), "impact", JSONMethodCodec.INSTANCE);
    ImpactPlugin plugin = new ImpactPlugin(registrar.context());
    channel.setMethodCallHandler(plugin);
    registrar.addViewDestroyListener(plugin);
  }

  private Context mContext;

  private ImpactPlugin(Context context) {
    this.mContext = context;
  }

  @Override
  public void onMethodCall(MethodCall call, Result result) {
    if (call.method.equals("getPlatformVersion")) {
      result.success("Android " + android.os.Build.VERSION.RELEASE);
    } else {
      result.notImplemented();
    }
  }

  @Override
  public boolean onViewDestroy(FlutterNativeView flutterNativeView) {
    return false;
  }
}
