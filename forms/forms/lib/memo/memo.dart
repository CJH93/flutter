//여러가지 input 요소들을 적용한 memo 앱을 구현합니다.
import 'package:flutter/material.dart';

class Memo extends StatelessWidget {
  const Memo({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Memo App',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: MemoList(),
    );
  }
}

class MemoList extends StatefulWidget {
  @override
  State<MemoList> createState() => _MemoListState();
}

class _MemoListState extends State<MemoList> {
  List<String> memos = []; //메모 추가삭제 등에 활용될 상태 데이터 변수 선언.

  void _addMemo(String memo) {
    setState(() {
      print('호출됨..');
      memos.add(memo);
    });
  }

  void _deleteMemo(int index) {
    setState(() {
      memos.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('메모 목록')),
      //내부의 List 를 대상으로 List 를 전개할때 builder 를 사용함..
      body: ListView.builder(
        itemCount: memos.length,
        itemBuilder: (context, index) {
          return Card(
            child: ListTile(
              title: Text(memos[index]),
              trailing: IconButton(
                onPressed: () {
                  _deleteMemo(index);
                },
                icon: Icon(Icons.delete),
              ),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          //이버튼이 눌려 지면, 메모를 추가 할 수 있도록 연결할 예정입니다.
          //그럴러면, 현재 앱위에 새롭게 앱(class) 가 올라와야 합니다.
          //이를 위해서 Navigator 의 라우트 기능을 이용할 예정입니다.
          //이는 나중에 다시 강의 할게요.
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => AddMemoScreen(addMemo: _addMemo),
            ),
          );
        },
        child: Icon(Icons.add),
      ),
    );
  }
}

class AddMemoScreen extends StatefulWidget {
  final Function(String) addMemo;

  const AddMemoScreen({required this.addMemo});

  @override
  _AddMemoScreenState createState() => _AddMemoScreenState();
}

class _AddMemoScreenState extends State<AddMemoScreen> {
  //인풋요소를 제어 하기 위한 컨트롤러 생성..반드시 초기에 생성하고, dispose() 를 오버라이드 해서 해제 해줘야 함.
  final TextEditingController _memoController = TextEditingController();

  @override
  void dispose() {
    _memoController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('메모 추가')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextField(
              controller: _memoController,
              decoration: InputDecoration(labelText: '메모'),
            ),
            SizedBox(height: 16.0),
            ElevatedButton(
              onPressed: () {
                //입력된 메모 값을 저장하는 로직을 작성 해야함.
                String memo = _memoController.text;
                if (memo.isNotEmpty) {
                  widget.addMemo(memo);
                  Navigator.pop(context);
                }
              },
              child: Text('저장'),
            ),
          ],
        ),
      ),
    );
  }
}
