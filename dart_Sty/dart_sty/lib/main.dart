import 'package:flutter/material.dart';

typedef Op = void Function(int x, int y);

void add(int x, int y) {
  print('${x + y}');
}

void minus(int x, int y) {
  print('${x - y}');
}

void main() {
  Op oper = add;
  oper(1, 2);

  print('hello world2');

  var name = 'jason';
  print('${name.toString()}' + ' there');

  dynamic i = 10;
  i = 'there';

  List<String> list = ['A', 'B', 'C'];

  final l2 = list.where((element) => element == 'A');
  print(l2);

  //Idol('test');
  Idol.fromMap({Map<});
}

class Idol {
  final String name;
  final int memberCount;
  Idol(this.name, this.memberCount);

  Idol.fromMap(Map<String, dynamic> map)
    : name = map['name'],
      memberCount = map['memberCount'];

  void sayName() {
    print('$name');
  }
}
