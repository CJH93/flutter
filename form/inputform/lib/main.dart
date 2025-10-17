import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  int selOption = 1;
  String selCity = '도시 1';
  bool isChecked = false;
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        body: Column(
          children: [
            Text('라디오 버튼'),
            RadioListTile(value: 1, groupValue: selOption, onChanged: (value) {
              setState(() {
                selOption = value!;
              });
            },title: Text('옵션1'),),
            RadioListTile(value: 2, groupValue: selOption, onChanged: (value) {
              setState(() {
                selOption = value!;
              });
            },title: Text('옵션1'),),
          SizedBox(height: 20,),
          Text('텍스트 필드'),
          TextField(
            decoration: InputDecoration(
              hintText: '이름 입력'
            ),
          ),
          SizedBox(height: 20,),
          Text('텍스트 필드'),
          DropdownButton(items: {
            
          }, onChanged: onChanged)
          ],
        ),
      ),
    )
  }
}
