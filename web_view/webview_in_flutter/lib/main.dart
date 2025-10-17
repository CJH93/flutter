import 'dart:io';

import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized;

  runApp(MaterialApp(home: HomeScreen()));
}

class HomeScreen extends StatelessWidget {
  late final WebViewController _controller;
  HomeScreen({super.key}) {
    _controller = WebViewController()
      ..loadRequest(Uri.parse('http://www.daum.net'))
      ..setJavaScriptMode(JavaScriptMode.unrestricted);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.orange,
        title: Text('Code'),
        centerTitle: true,
      ),
      body: WebViewWidget(controller: _controller),
    );
  }
}
