import 'package:alert_app/models/User.dart';
import 'package:alert_app/bloc/AuthBloc.dart';
import 'ApiProvider.dart';
import 'dart:io';


class UserProvider {

  static Future<Map> updateProfile(Map formData) async {
    Map response = await ApiProvider.post("updateprofile", formData);
    return response;
  }

  static Future<Map> updateCountry(String country) async {
    Map response = await ApiProvider.post("updateprofile", {
      "country": country
    });

    if (response != null && response["user"] != null) {
      User user;
      user = User.fromJson(response["user"]);
      authBloc.user = user;
    }
    return response;
  }

  static Future<Map<String, dynamic>> register(User user) async {
    final response = await ApiProvider.post("signup", user.toJson());
    if (response != null && response["user"] != null) {
      user = User.fromJson(response["user"]);
      authBloc.user = user;
      authBloc.setToken(CustomerAccessToken(accessToken: response["token"], expiresAt: null, userId: user.id));
    }
    return response;
  }

  static Future<Map<String, dynamic>> login(User user) async {
    final response = await ApiProvider.post("login", user.toJson());
    if (response != null && response["user"] != null) {
      user = User.fromJson(response["user"]);
      authBloc.user = user;
      authBloc.setToken(CustomerAccessToken(accessToken: response["token"], expiresAt: null, userId: user.id));
    }
    return response;
  }

  static Future<Map> sendResetPasswordOTP(String email) async {
    Map response = await ApiProvider.post("forgot", {
      "email": email
    });
    return response;
  }

  static Future<Map> validatePasswordOTP(String otp) async {
    Map response = await ApiProvider.get("validateToken/$otp");
    return response;
  }

  static Future<Map> postAccountPassword(String password, String text) async {
    Map response = await ApiProvider.post("account/password", {
      "password": password
    });
    return response;
  }

  static Future<Map> validatePurchaseCode(String code) async {
    Map response = await ApiProvider.get("validateCode/$code");
    return response;
  }

  static Future<void> downloadPDF() async {
    await ApiProvider.downloadFile("account/downloadPDF", "profile.pdf");

  }


  static Future<Map> postTermAndCondittion() async {
    Map response = await ApiProvider.post("termAndCondittion", {});
    return response;
  }

  static Future<Map> inviteEmail(String email) async {
    Map response = await ApiProvider.post("invitesemail", {
      "email": email
    });
    return response;
  }


}