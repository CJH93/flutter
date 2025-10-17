import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

// 무상태(Stateless) 란, 한 번 랜더링된 이후 절대 재랜더링이 되지 않는 특성을 가진 위젯을 뜻함
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(backgroundColor: Colors.amber, title: Text('앱바 제목')),
        body: Column(
          children: [
            // flexible 위젯 : Row 나 Col 내부에 사용되는 위젯. 자신의 크기만큼의 최소한만 사용. 만약 매개변수를 사용하면 비율만큼 공간을 사용하도록 설정할 수 있음
            Flexible(
              flex: 1,
              child: Container(height: 50.0, width: 50.0, color: Colors.red),
            ),
            Flexible(
              flex: 1,
              child: Container(height: 50.0, width: 50.0, color: Colors.blue),
            ),
          ],
        ),

        // SizedBox(
        //   height: double.infinity, // 반대축에서 이동할 공간을 제공하기 위해 높이를 최대한으로 설정하는 문법
        //   child: Row(
        //     // 주축 정렬기준을 설정
        //     mainAxisAlignment: MainAxisAlignment.start,
        //     crossAxisAlignment: CrossAxisAlignment.center,

        //     children: [
        //       Container(height: 50.0, width: 50.0, color: Colors.red),
        //       SizedBox(width: 12.0),
        //       Container(height: 50.0, width: 50.0, color: Colors.blue),
        //       SizedBox(width: 12.0),
        //       Container(height: 50.0, width: 50.0, color: Colors.green),
        //       SizedBox(width: 12.0),
        //     ],
        //   ),
        // ),

        // Center(
        //   child: SafeArea(
        //     bottom: true,
        //     top: true,
        //     right: true,
        //     left: true,
        //     child: Container(color: Colors.red, width: 300.0, height: 300.0),
        //   ),
        // ),
      ),
    );
  }
}
