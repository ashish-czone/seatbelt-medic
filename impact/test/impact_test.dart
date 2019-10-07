import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:impact/impact.dart';

void main() {
  const MethodChannel channel = MethodChannel('impact');

  setUp(() {
    channel.setMockMethodCallHandler((MethodCall methodCall) async {
      return '42';
    });
  });

  tearDown(() {
    channel.setMockMethodCallHandler(null);
  });

  test('getPlatformVersion', () async {
    expect(await Impact.platformVersion, '42');
  });
}
