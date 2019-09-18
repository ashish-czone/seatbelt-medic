import 'package:alert_app/models/Invite.dart';
import 'ApiProvider.dart';

class ContactProvider {


  static Future<Map<String, dynamic>> invite(Invite invite) async {
    final response = await ApiProvider.post("invite", invite.toJson());
    return response;
  }

}