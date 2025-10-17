import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

class HomeScreen extends StatelessWidget {
  late WebViewController _webViewController;

  // = WebViewController()
  // ..loadRequest(Uri.parse('https://blog.codefactory.ai'))
  //..setJavaScriptMode(JavaScriptMode.unrestricted);

  //const HomeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.orange,
        title: Text('Code factory'),
        centerTitle: true,
      ),
      body: WebViewWidget(controller: _webViewController),
    );
  }
}
