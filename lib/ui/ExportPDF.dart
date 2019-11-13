import 'dart:isolate';

import 'package:flutter/material.dart';
import 'dart:async';
import 'package:path_provider/path_provider.dart';
import 'package:flutter_downloader/flutter_downloader.dart';
import 'package:permission_handler/permission_handler.dart';
import 'dart:io';
import 'package:alert_app/config.dart';
import 'package:alert_app/bloc/AuthBloc.dart';
import 'dart:ui';
import 'package:open_file/open_file.dart';

class Downloader extends StatefulWidget {
  final TargetPlatform platform;

  Downloader({Key key, this.title, this.platform}) : super(key: key);

  final String title;

  @override
  _DownloaderState createState() => new _DownloaderState();
}

class _DownloaderState extends State<Downloader> with WidgetsBindingObserver {
  final _documents = [
    {
      'name': 'Profile PDF1',
      'link': Config.apiUrl + "account/downloadPDF"
    }
  ];

  List<_TaskInfo> _tasks;
  List<_ItemHolder> _items;
  bool _isLoading;
  bool _permissionReady;
  String _localPath;
  ReceivePort _port = ReceivePort();

  static _DownloaderState instance;

  @override
  void initState() {
    super.initState();
    instance = this;
    _bindBackgroundIsolate();
    FlutterDownloader.registerCallback(downloadCallback);

    _isLoading = true;
    _permissionReady = false;

    _prepare();
  }

  static void downloadCallback(
      String id, DownloadTaskStatus status, int progress) {
    print(
        'Download task ($id) is in status ($status) and process ($progress)');
    final SendPort send =
    IsolateNameServer.lookupPortByName('downloader_send_port');
    send.send([id, status, progress]);

  }

  void onDownloadCompletion(_TaskInfo task){


    if(task.status == DownloadTaskStatus.complete){
      _openDownloadedFile(task) .then((success) {
        if (!success) {
          Scaffold.of(context).showSnackBar(
              SnackBar(
                  content: Text(
                      'Cannot open this file')));
        }
      });
    }else if(task.status == DownloadTaskStatus.failed){
      Scaffold.of(context).showSnackBar(
          SnackBar(
              content: Text(
                  'Download failed, please try again!')));
    }
  }

  void _bindBackgroundIsolate() {
    bool isSuccess;
    try{
      isSuccess = IsolateNameServer.registerPortWithName(
          _port.sendPort, 'downloader_send_port'
      );
    }
    catch(e){
      print(e);
    }
    print("IsolateNameServer::registerPortWithName "+isSuccess.toString());
    if (!isSuccess) {
      _unbindBackgroundIsolate();
      _bindBackgroundIsolate();
      return;
    }
    _port.listen((dynamic data) {
      print('UI Isolate Callback: $data');
      String id = data[0];
      DownloadTaskStatus status = data[1];
      int progress = data[2];

      final task = _tasks?.firstWhere((task) => task.taskId == id);
      if (task != null) {
        setState(() {
          task.status = status;
          task.progress = progress;
        });
        onDownloadCompletion(task);
      }
    });
  }

  void _unbindBackgroundIsolate() {
    IsolateNameServer.removePortNameMapping('downloader_send_port');
  }

  @override
  void dispose(){
    _unbindBackgroundIsolate();
    super.dispose();
  }

  void downloadFile() async{
    var _this = this;
    var _localPath = (await _findLocalPath()) + '/Download/Profile.pdf';
    HttpClient client = new HttpClient();

    print(Config.apiUrl + "account/downloadPDF?user_id="+authBloc.user.id);
    client.getUrl(Uri.parse(Config.apiUrl + "account/downloadPDF?user_id="+authBloc.user.id))
        .then((HttpClientRequest request) {
      return request.close();
    })
        .then((HttpClientResponse response) {
      _this.setState((){
        _isLoading = false;
      });
      response.pipe(new File(_localPath).openWrite());
      OpenFile.open(_localPath, type: ".pdf", uti: "com.adobe.pdf");
      print(_localPath);
    });
  }

  @override
  Widget build(BuildContext context) {
    if(widget.platform == TargetPlatform.iOS){
      return RawMaterialButton(
        onPressed: () {
          if(_isLoading){
            return null;
          }
          downloadFile();
          this.setState((){
            _isLoading = true;
          });
        },
        child: Container(
          width: double.infinity,
          decoration: BoxDecoration(
              borderRadius:
              BorderRadius.circular(4.0),
              color: Colors.white,
              border: Border.all(
                  color: Color(0xb3000000))),
          padding: EdgeInsets.symmetric(
              vertical: 15.0, horizontal: 30.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              Container(
                padding: EdgeInsets.only(right: 10.0),
                child: Text(
                  "Export PDF",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                      color: Color(0xb3373a3c),
                      fontSize: 20.0),
                ),
              ),
              SizedBox(
                  width: 20.0,
                  height: 20.0,
                  child: _isLoading ? CircularProgressIndicator(
                    valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                    backgroundColor: Colors.red,
                    strokeWidth: 2.0,
                  ): Icon(Icons.file_download,)
              )
            ],
          ),
        ),
      );
    }else{
      var item = _items[0];
      return Builder(
        builder: (context) => _isLoading
            ? CircularProgressIndicator()
            : Container(
          child: _buildActionForTask(item.task),
        ),
      );
    }

  }

  Widget _buildActionForTask(_TaskInfo task) {
    if (task.status == DownloadTaskStatus.undefined || task.status == DownloadTaskStatus.complete) {
      return RawMaterialButton(
        onPressed: () {
          if (!_permissionReady) {
            _checkPermission().then((hasGranted) {
              setState(() {
                _permissionReady = hasGranted;
              });
              _requestDownload(task);
            });
          } else {
            _requestDownload(task);
          }
        },
        child: Container(
          width: double.infinity,
          decoration: BoxDecoration(
              borderRadius:
              BorderRadius.circular(4.0),
              color: Colors.white,
              border: Border.all(
                  color: Color(0xb3000000))),
          padding: EdgeInsets.symmetric(
              vertical: 15.0, horizontal: 30.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              Container(
                padding: EdgeInsets.only(right: 10.0),
                child: Text(
                  "Export PDF",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                      color: Color(0xb3373a3c),
                      fontSize: 20.0),
                ),
              ),
              SizedBox(
                  width: 20.0,
                  height: 20.0,
                  child: Icon(Icons.file_download,)
              )
            ],
          ),
        ),
      );
    } else if (task.status == DownloadTaskStatus.running) {
      return RawMaterialButton(
        onPressed: () {

        },
        child: Container(
          width: double.infinity,
          decoration: BoxDecoration(
              borderRadius:
              BorderRadius.circular(4.0),
              color: Colors.white,
              border: Border.all(
                  color: Color(0xb3000000))),
          padding: EdgeInsets.symmetric(
              vertical: 15.0, horizontal: 30.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              Container(
                padding: EdgeInsets.only(right: 10.0),
                child: Text(
                  "Export PDF",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                      color: Color(0xb3373a3c),
                      fontSize: 20.0),
                ),
              ),
              SizedBox(
                  width: 20.0,
                  height: 20.0,
                  child: CircularProgressIndicator(
                    valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                    backgroundColor: Colors.red,
                    strokeWidth: 2.0,
                  )
              )
            ],
          ),
        ),
      );
    } else if (task.status == DownloadTaskStatus.failed) {
      return RawMaterialButton(
        onPressed: () {
          _retryDownload(task);
        },
        child: Container(
          width: double.infinity,
          decoration: BoxDecoration(
              borderRadius:
              BorderRadius.circular(4.0),
              color: Colors.white,
              border: Border.all(
                  color: Color(0xb3000000))),
          padding: EdgeInsets.symmetric(
              vertical: 15.0, horizontal: 30.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              Container(
                padding: EdgeInsets.only(right: 10.0),
                child: Text(
                  "Export PDF",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                      color: Color(0xb3373a3c),
                      fontSize: 20.0),
                ),
              ),
              SizedBox(
                  width: 20.0,
                  height: 20.0,
                  child: Icon(Icons.refresh, color: Colors.green,)
              )
            ],
          ),
        ),
      );
    } else {
      return null;
    }
  }



  void _requestDownload(_TaskInfo task) async {
    CustomerAccessToken token = await authBloc.getToken();
    task.taskId = await FlutterDownloader.enqueue(
        url: task.link+"?user_id="+authBloc.user.id,
        headers: {
          //"auth": "test_for_sql_encoding",
          HttpHeaders.authorizationHeader: "Bearer ${token.accessToken}"
        },
        savedDir: _localPath,
        showNotification: true,
        openFileFromNotification: true);
  }

  void _retryDownload(_TaskInfo task) async {
    String newTaskId = await FlutterDownloader.retry(taskId: task.taskId);
    task.taskId = newTaskId;
  }

  Future<bool> _openDownloadedFile(_TaskInfo task) {
    return FlutterDownloader.open(taskId: task.taskId);
  }

  Future<bool> _checkPermission() async {
    if (widget.platform == TargetPlatform.android) {
      PermissionStatus permission = await PermissionHandler()
          .checkPermissionStatus(PermissionGroup.storage);
      if (permission != PermissionStatus.granted) {
        Map<PermissionGroup, PermissionStatus> permissions =
            await PermissionHandler()
                .requestPermissions([PermissionGroup.storage]);
        if (permissions[PermissionGroup.storage] == PermissionStatus.granted) {
          return true;
        }
      } else {
        return true;
      }
    } else {
      return true;
    }
    return false;
  }

  Future<Null> _prepare() async {
    int count = 0;
    _tasks = [];
    _items = [];

    _tasks.addAll(_documents.map((document) =>
        _TaskInfo(name: document['name'], link: document['link'])));
    for (int i = count; i < _tasks.length; i++) {
      _items.add(_ItemHolder(name: _tasks[i].name, task: _tasks[i]));
      count++;
    }

    _permissionReady = await _checkPermission();

    _localPath = (await _findLocalPath()) + '/Download';

    final savedDir = Directory(_localPath);
    bool hasExisted = await savedDir.exists();
    if (!hasExisted) {
      savedDir.create();
    }

    setState(() {
      _isLoading = false;
    });
  }

  Future<String> _findLocalPath() async {
    final directory = widget.platform == TargetPlatform.android
        ? await getExternalStorageDirectory()
        : await getApplicationDocumentsDirectory();
    return directory.path;
  }
}

class _TaskInfo {
  final String name;
  final String link;

  String taskId;
  int progress = 0;
  DownloadTaskStatus status = DownloadTaskStatus.undefined;

  _TaskInfo({this.name, this.link});
}

class _ItemHolder {
  final String name;
  final _TaskInfo task;

  _ItemHolder({this.name, this.task});
}
