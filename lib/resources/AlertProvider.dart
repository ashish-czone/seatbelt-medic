import 'package:alert_app/models/Alert.dart';
import 'ApiProvider.dart';

class AlertProvider {

  static Future<Map<String, dynamic>> getAlerts() async {
    final response = await ApiProvider.get("alerts");
    return response;
  }


}