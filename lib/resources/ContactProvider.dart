import 'package:alert_app/models/Invite.dart';
import 'ApiProvider.dart';

class ContactProvider {

  static Future<Map<String, dynamic>> invite(Invite invite) async {
    final response = await ApiProvider.post("invite", invite.toJson());
    return response;
  }

  static Future<Map<String, dynamic>> getInviteContact() async {
    final response = await ApiProvider.get("invite");
    return response;
  }

  static Future<Map<String, dynamic>> checkCurrentContact() async {
    final response = await ApiProvider.get("checkcurrentcontact");
    return response;
  }

  static Future<Map<String, dynamic>> rejectInviteContact(String inviteId) async {
    final response = await ApiProvider.delete("invite/$inviteId");
    return response;
  }

  static Future<Map<String, dynamic>> deleteContact(String inviteId) async {
    final response = await ApiProvider.delete("invite/$inviteId");
    return response;
  }

  static Future<Map<String, dynamic>> acceptInviteContact(String inviteId) async {
    final response = await ApiProvider.get("inviteaccept/$inviteId");
    return response;
  }

  static Future<Map<String, dynamic>> incomingAlerts() async {
    final response = await ApiProvider.get("alerts/incoming");
    return response;
  }

}