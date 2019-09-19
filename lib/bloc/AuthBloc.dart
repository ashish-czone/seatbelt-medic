import 'dart:async';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import 'package:alert_app/models/User.dart';
import 'package:alert_app/resources/ApiProvider.dart';
import 'package:firebase_messaging/firebase_messaging.dart';

enum FutureState{
  pending, error, success
}

class AuthBloc{

  final StreamController<CustomerAccessToken> _streamController = StreamController.broadcast();

  final StreamController<FutureState> _futureStreamController = StreamController.broadcast();

  User user;

  AuthBloc(){
    initialize();
  }

  initialize() async{
    _streamController.sink.add(await getToken());
  }

  Stream<CustomerAccessToken> get stream{
    return _streamController.stream;
  }

  Stream<FutureState> get futureStream{
    return _futureStreamController.stream;
  }

  void setToken(CustomerAccessToken token) async{
    SharedPreferences prefs = await SharedPreferences.getInstance();
    prefs.setString("auth.token", jsonEncode(token));
    _streamController.sink.add(token);
  }

  Future<CustomerAccessToken> getToken() async{
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String token = prefs.getString("auth.token");
    if(token == null){
      return null;
    }
    Map<String, dynamic> json = jsonDecode(token);
    return CustomerAccessToken.fromJson(json);
  }


  Future<Map<String, dynamic>> login(String username, String password) async{
     var jsonData = {
       "username": username,
       "password" : password
     };
    final response = await ApiProvider.post("login", jsonData);
    if(response["user"] != null){
      user = User.fromJson(response["user"]);
      setToken(CustomerAccessToken(accessToken: response["token"], expiresAt: null, userId: response['user']['_id']));
      FirebaseMessaging _firebaseMessaging = FirebaseMessaging();
      _firebaseMessaging.getToken().then((String token) {
        assert(token != null);

        //print(token);
        sentAlert(token);

      });
    }
    return response;
  }


  static Future<Map> sentAlert(String fcmToken) async {
    Map response = await ApiProvider.post("addDevices", {
      "fcmToken": fcmToken
    });
    return response;
  }


  Future<void> logout() async{
    SharedPreferences prefs = await SharedPreferences.getInstance();
    prefs.remove("auth.token");
  }



  Future<Map<String, dynamic>> register(User user) async{

    final response = await ApiProvider.post("signup", user.toJson());
    if(response["user"] != null){
      user = User.fromJson(response["user"]);
      setToken(CustomerAccessToken(accessToken: response["token"], expiresAt: null, userId: user.id));

    }
    return response;
  }


  void dispose(){
    _streamController.close();
  }
}

class CustomerAccessToken{

  final String accessToken;
  final DateTime expiresAt;
  final String userId;

  CustomerAccessToken({@required this.accessToken, @required this.expiresAt, @required this.userId});

  CustomerAccessToken.fromJson(Map<String, dynamic> json)
      : accessToken = json['accessToken'],
        expiresAt = json['expiresAt'] != 'null'? DateTime.parse(json['expiresAt']): null,
      userId = json['userId'];

  Map<String, dynamic> toJson() => {
    'accessToken' : accessToken,
    'expiresAt' : expiresAt.toString(),
    'userId': userId
  };
}

final AuthBloc authBloc = AuthBloc();
