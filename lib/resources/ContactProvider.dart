import 'package:http/http.dart' as http;
import 'package:alert_app/models/User.dart';
import 'dart:io';
import 'dart:convert';
import 'package:alert_app/bloc/AuthBloc.dart';
import 'ApiProvider.dart';
import 'package:alert_app/models/User.dart';
import 'package:alert_app/bloc/AuthBloc.dart';

class ContactProvider {


  static Future<Map<String, dynamic>> invite(User user) async {
    final response = await ApiProvider.post("login", user.toJson());
    if (response != null && response["user"] != null) {
      user = User.fromJson(response["user"]);
      authBloc.setToken(CustomerAccessToken(accessToken: response["token"], expiresAt: null, userId: user.id));
    }
    return response;
  }

}