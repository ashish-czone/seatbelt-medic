import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:alert_app/bloc/AuthBloc.dart';
import 'package:alert_app/config.dart';
import 'dart:convert';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:flutter/material.dart';
import 'package:path_provider/path_provider.dart';
import 'package:flutter_downloader/flutter_downloader.dart';

class DataList<T> {
  final bool success;

  List<T> data;
  T Function(Map<String, dynamic>) fromJson;

  DataList({
    this.success,
    List<dynamic> data,
    this.fromJson
  }) {
    castDataToList(data);
  }

  factory DataList.fromJson(Map<String, dynamic> json, T fromJson(Map<String, dynamic> o)) {
    return DataList(
      success: json['success'],
      data: json['data'],
      fromJson: fromJson,
    );
  }

  void castDataToList(jsonData) {
    this.data = List<T>.from(jsonData.map((x) => fromJson(x)));
  }
}

class ApiProvider{

  static Future<Map> post(String url, Map body) async{
    try{
      CustomerAccessToken token = await authBloc.getToken();
      Map<String, String> headers = {
        HttpHeaders.contentTypeHeader: "application/json",
        HttpHeaders.acceptHeader: "application/json"
      };
      if(token != null){
        headers[HttpHeaders.authorizationHeader] = "Bearer ${token.accessToken}";
      }
      var response = await http.post("${Config.apiUrl}${url}", headers: headers,
        body: jsonEncode(body)
      );
      if(response.statusCode == 200){
        Map<String, dynamic> decoded = jsonDecode(response.body);
        return decoded;
      }else{
        // Do something
      }
    }
    on Exception catch(e){
      if( e is SocketException){
          Fluttertoast.showToast(
              msg: e.osError.toString(),
              toastLength: Toast.LENGTH_SHORT,
              gravity: ToastGravity.CENTER,
              timeInSecForIos: 1,
              backgroundColor: Colors.white,
              textColor: Colors.red,
              fontSize: 16.0
          );
        }
      print(e);
    }
    return null;
  }


  static Future<Map<String, dynamic>> get(String url) async{
    try{
      CustomerAccessToken token = await authBloc.getToken();
      Map<String, String> headers = {
        HttpHeaders.contentTypeHeader: "application/json",
        HttpHeaders.acceptHeader: "application/json"
      };
      if(token != null){
        headers[HttpHeaders.authorizationHeader] = "Bearer ${token.accessToken}";
      }
      var response = await http.get("${Config.apiUrl}${url}", headers: headers);
      if(response.statusCode == 200){
        Map<String, dynamic> jsonData = json.decode(response.body);
        return jsonData;

      }else{
        // Do something
      }
    }
    on Exception catch(e){
      print(e);
    }
    return null;
  }


  static Future<Map<String, dynamic>> delete(String url) async{
    try{
      CustomerAccessToken token = await authBloc.getToken();
      Map<String, String> headers = {
        HttpHeaders.contentTypeHeader: "application/json",
        HttpHeaders.acceptHeader: "application/json"
      };
      if(token != null){
        headers[HttpHeaders.authorizationHeader] = "Bearer ${token.accessToken}";
      }
      var response = await http.delete("${Config.apiUrl}${url}", headers: headers);
      if(response.statusCode == 200){
        Map<String, dynamic> jsonData = json.decode(response.body);
        return jsonData;
      }else{
        // Do something
      }
    }
    on Exception catch(e){
      print(e);
    }
    return null;
  }


  static Future<void> downloadFile(String url, String filename) async {
    CustomerAccessToken token = await authBloc.getToken();
    Map<String, String> headers = {
      //HttpHeaders.contentTypeHeader: "application/json",
      //HttpHeaders.acceptHeader: "application/json"
    };
    if(token != null){
      headers[HttpHeaders.authorizationHeader] = "Bearer ${token.accessToken}";
    }
    var completeUrl = "${Config.apiUrl}${url}";

    //String dir = (await getApplicationDocumentsDirectory()).path;
    //File file = new File('$dir/$filename');
    //await file.writeAsBytes(bytes);
    var _localPath = (await findLocalPath()) + '/Download';
    await FlutterDownloader.enqueue(
        url: completeUrl,
        headers: headers,
        savedDir: _localPath,
        showNotification: true,
        fileName: filename,
        openFileFromNotification: true);
    //return file;
  }

  static Future<String> findLocalPath() async {
    final directory = await getApplicationDocumentsDirectory();
    return directory.path;
  }
}