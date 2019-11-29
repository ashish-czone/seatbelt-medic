import 'dart:async';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import 'package:alert_app/models/User.dart';
import 'package:alert_app/resources/ApiProvider.dart';


enum FutureState{
  pending, error, success
}

class AuthBloc{

  final StreamController<CustomerAccessToken> _streamController = StreamController.broadcast();

  final StreamController<FutureState> _futureStreamController = StreamController.broadcast();

  final StreamController<int> _contactsStreamController = StreamController.broadcast();

  final StreamController<int> _notificationsStreamController = StreamController.broadcast();

  final StreamController<bool> accessStreamController = StreamController.broadcast();

  User _user;

  set user (User user){
    _user = user;
    saveState();
  }

  User get user{
    return _user;
  }

  int contactsCount = 0;

  bool onboarded = false;
  bool termsAccepted = false;

  bool hasSplashRun = false;

  AuthBloc(){
    initialize();
  }

  initialize() async{
    _streamController.sink.add(await getToken());
    await loadState();
    _notificationsStreamController.sink.add(getNotificationsCount());

  }

  void saveState() async{
    SharedPreferences prefs = await SharedPreferences.getInstance();
    prefs.setString("auth.state", jsonEncode({
      "user": user.toJson(),
      "contactsCount": contactsCount,
      "onboarded": onboarded
    }));
  }

  void removeState() async{
    SharedPreferences prefs = await SharedPreferences.getInstance();
    prefs.remove("auth.state");
  }

  Future loadState() async{
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String state = prefs.getString("auth.state");
    if(state == null){
      return null;
    }
    Map<String, dynamic> decodedState = jsonDecode(state);
    user = User.fromJson(decodedState['user']);
    contactsCount = decodedState['contactsCount'];
    onboarded = decodedState['onboarded'];
    updateNotificationsCount();
  }

  Stream<CustomerAccessToken> get stream{
    return _streamController.stream;
  }

  Stream<FutureState> get futureStream{
    return _futureStreamController.stream;
  }

  void setContactsCount(int count){

    contactsCount = count;
    _contactsStreamController.sink.add(count);
    _notificationsStreamController.sink.add(getNotificationsCount());
    saveState();
  }

  Stream<int> getContactsStream(){
    return _contactsStreamController.stream;
  }

  int getNotificationsCount(){
    int count = 0;
    if(user == null){
      return 0;
    }
    if(user.isImpactDetectionEnabled == null || !user.isImpactDetectionEnabled){
      count++;
    }
    if(contactsCount == 0){
      count++;
    }
    return count;
  }

  Stream<int> getNotificationsStream(){
    return _notificationsStreamController.stream;
  }

  void updateNotificationsCount(){
    _notificationsStreamController.sink.add(getNotificationsCount());
  }


  void removeToken() async{
    SharedPreferences prefs = await SharedPreferences.getInstance();
    prefs.remove("auth.token");
  }

  void setToken(CustomerAccessToken token) async{
    SharedPreferences prefs = await SharedPreferences.getInstance();
    prefs.setString("auth.token", jsonEncode(token));
    _streamController.sink.add(token);
    saveState();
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
//      FirebaseMessaging _firebaseMessaging = FirebaseMessaging();
//      _firebaseMessaging.getToken().then((String token) {
//        assert(token != null);
//
//        //print(token);
//
//      });
    }
    return response;
  }

  Future<void> logout() async{
    authBloc.hasSplashRun = false;
    SharedPreferences prefs = await SharedPreferences.getInstance();
    prefs.remove("auth.token");
    prefs.remove("auth.state");
  }

  Future<Map<String, dynamic>> register(User user) async{

    final response = await ApiProvider.post("signup", user.toJson());
    if(response["user"] != null){
      user = User.fromJson(response["user"]);
      setToken(CustomerAccessToken(accessToken: response["token"], expiresAt: null, userId: user.id));

    }
    return response;
  }

//  pushNamedAndRemoveUntil

  void dispose(){
    _streamController.close();
    _futureStreamController.close();
    _contactsStreamController.close();
    _notificationsStreamController.close();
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
