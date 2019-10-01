import 'dart:async';
import 'package:flutter/material.dart';
import 'package:alert_app/models/User.dart';
import 'package:alert_app/resources/ApiProvider.dart';
import 'package:alert_app/models/Survey.dart';

enum FutureState{
  pending, error, success
}

class SurveyBloc{

  final StreamController<CustomerAccessToken> _streamController = StreamController.broadcast();

  final StreamController<FutureState> _futureStreamController = StreamController.broadcast();

  User user;



  Stream<CustomerAccessToken> get stream{
    return _streamController.stream;
  }

  Stream<FutureState> get futureStream{
    return _futureStreamController.stream;
  }


  Future<Map> addSurvey(Survey survey){

    return ApiProvider.post("survey", survey.toJson());

  }


  Future<DataList<Survey>> getSurveys() async{

    Map jsonData = await ApiProvider.get("survey");
    return DataList<Survey>.fromJson(jsonData, Survey.fromJsonResult);

  }


  void dispose(){
    _streamController.close();
    _futureStreamController.close();
  }
}

class CustomerAccessToken{

  final String accessToken;
  final DateTime expiresAt;
  CustomerAccessToken({@required this.accessToken, @required this.expiresAt});

  CustomerAccessToken.fromJson(Map<String, dynamic> json)
      : accessToken = json['accessToken'],
        expiresAt = json['expiresAt'] != 'null'? DateTime.parse(json['expiresAt']): null;

  Map<String, dynamic> toJson() => {
    'accessToken' : accessToken,
    'expiresAt' : expiresAt.toString()
  };
}

final SurveyBloc surveyBloc = SurveyBloc();
