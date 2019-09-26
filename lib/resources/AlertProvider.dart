import 'ApiProvider.dart';

class AlertProvider {

  static Future<Map<String, dynamic>> getAlerts() async {
    final response = await ApiProvider.get("alerts");
    return response;
  }


  static Future<Map<String, dynamic>> getAlertsHistory() async {
    final response = await ApiProvider.get("alerts/history");
    return response;
  }


}