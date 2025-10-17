import 'dart:math';

import 'package:flutter/material.dart';

void main() {
  runApp(YourApp());
}

class YourApp extends StatelessWidget {
  const YourApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: '이건 MAT 제목',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: YourHomepage(),
      // home: Scaffold(
      //   appBar: AppBar(
      //     title: Text('Hello World'),
      //     backgroundColor: Colors.amber,
      //   ),
      //   body: Text('Hello World', style: TextStyle(fontSize: 40)),
      // ),
    );
  }
}

class YourHomepage extends StatelessWidget {
  const YourHomepage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Hello World2'),
        backgroundColor: Colors.amber,
      ),
      body: Text('Hello World', style: TextStyle(fontSize: 40)),
    );
  }
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Demo',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: MyHomePage(title: '플러터 데모 홈'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  final String title;

  const MyHomePage({super.key, required this.title});

  @override
  _MyHomePageState createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _count = 0;

  void increment() {
    setState(() {
      _count++;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.title)),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [Text('아래 버튼 클릭'), Text('$_count')],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: increment,
        tooltip: '클릭',
        child: Icon(Icons.add),
      ),
    );
  }
}
