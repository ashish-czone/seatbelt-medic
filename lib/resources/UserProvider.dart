import 'package:alert_app/models/User.dart';
import 'package:alert_app/bloc/AuthBloc.dart';
import 'ApiProvider.dart';
import 'package:firebase_messaging/firebase_messaging.dart';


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
      FirebaseMessaging _firebaseMessaging = FirebaseMessaging();
      _firebaseMessaging.getToken().then((String token) {
        assert(token != null);

        //print(token);
        sentAlert(token);

      });
    }
    return response;
  }

  static Future<Map<String, dynamic>> socialSignUp(User user) async {
    final response = await ApiProvider.post("socialsignup", user.toJson());
    if (response != null && response["user"] != null) {
      user = User.fromJson(response["user"]);
      authBloc.user = user;
      authBloc.setToken(CustomerAccessToken(accessToken: response["token"], expiresAt: null, userId: user.id));
      authBloc.setContactsCount(response["contactsCount"]);
      FirebaseMessaging _firebaseMessaging = FirebaseMessaging();
      _firebaseMessaging.getToken().then((String token) {
        assert(token != null);

        //print(token);
        sentAlert(token);

      });
    }
    return response;
  }

  static Future<Map<String, dynamic>> login(User user) async {
    final response = await ApiProvider.post("login", user.toJson());
    if (response != null && response["user"] != null) {
      user = User.fromJson(response["user"]);
      authBloc.user = user;
      authBloc.setToken(CustomerAccessToken(accessToken: response["token"], expiresAt: null, userId: user.id));
      authBloc.setContactsCount(response["contactsCount"]);
      FirebaseMessaging _firebaseMessaging = FirebaseMessaging();
      _firebaseMessaging.getToken().then((String token) {
        assert(token != null);

        //print(token);
       sentAlert(token);

      });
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

  static Future<Map> postAccountPassword(String password, String email, String otp) async {
    Map response = await ApiProvider.post("account/password", {
      "email": email,
      "token": otp,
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

  static Future<Map> sentAlert(String fcmToken) async {
    Map response = await ApiProvider.post("addDevice", {
      "fcm_token": fcmToken
    });
    return response;
  }

  static Future<Map> sendNotification(Map<String, dynamic> location) async {
    Map response = await ApiProvider.post("sendnotification", location);
    return response;
  }

  static Future<Map> cancelNotification(String id) async {
    Map response = await ApiProvider.post("cancelnotification", {"id": id});
    return response;
  }



}