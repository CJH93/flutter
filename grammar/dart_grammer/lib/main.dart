import 'package:flutter/material.dart';

class Snack {
  String? name;
}

class Product {
  String name;
  int qa;

  Product(this.name, this.qa);

  void printDe() {
    print('Product : ${name}, Qa : ${qa}');
  }
}

class Order {
  List<Product> products = [];

  Order addProd(String name, int qa) {
    var product = Product(name, qa);
    products.add(product);
    return this;
  }

  void orderDetailis() {
    print('Order Details..');
    for (var product in products) {
      product.printDe();
    }
  }
}

class MenuItem {
  String name;
  double price;

  MenuItem(this.name, this.price);
}

class Cafe {
  late List<MenuItem> menu;

  Cafe() {
    menu = [
      MenuItem("아메리카노", 3000),
      MenuItem("카페라티", 5000),
      MenuItem("단거", 6000),
    ];
  }

  void displayMenu() {
    print('메뉴');
    for (var item in menu) {
      print("${item.name} - ${item.price}");
    }
  }

  double placeOrder(String itemName, int quantity) {
    for (var item in menu) {
      if (item.name == itemName) {
        double totalPrice = item.price * quantity;

        print("주문한 메뉴 : ${itemName}");
        print("수량 : ${quantity}");
        print("총 가격 : ${totalPrice}");

        return totalPrice;
      }
    }
    print('존재하지 않는 메뉴..');
    return 0;
  }
}

class Rect {
  double w;
  double h;

  Rect(this.w, this.h);

  Rect.square(double side) : w = side, h = side;

  Rect.trapezoid(double upp, double lower, this.h) : w = (upp + lower) / 2;

  double getArea() {
    return w * h;
  }
}

void main() {
  // Rect r1 = Rect(10, 20);
  // Rect r2 = Rect.square(15);
  // Rect r3 = Rect.trapezoid(30, 40, 10);

  // print(r3.getArea());

  // var order = Order()
  //   ..addProd('Apple', 3)
  //   ..addProd('Orange', 10);

  // order.orderDetailis();

  // Cafe cafe = Cafe();

  // String itemName = '카페라티';
  // int qa = 5;

  // print('카페 메뉴를 확인하세요.');
  // cafe.displayMenu();

  // double total = cafe.placeOrder(itemName, qa);

  // print('$total');

  runApp(const MyApp());
}



class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        // This is the theme of your application.
        //
        // TRY THIS: Try running your application with "flutter run". You'll see
        // the application has a purple toolbar. Then, without quitting the app,
        // try changing the seedColor in the colorScheme below to Colors.green
        // and then invoke "hot reload" (save your changes or press the "hot
        // reload" button in a Flutter-supported IDE, or press "r" if you used
        // the command line to start the app).
        //
        // Notice that the counter didn't reset back to zero; the application
        // state is not lost during the reload. To reset the state, use hot
        // restart instead.
        //
        // This works for code too, not just values: Most code changes can be
        // tested with just a hot reload.
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: Scaffold(
        appBar: AppBar(title: Text('위젯 계층 구조')),
        body: Center(child: myWidget),
        // Center(
        //   child: Column(
        //     mainAxisAlignment: MainAxisAlignment.center,
        //     children: [
        //       Text('첫번째 텍스트'),
        //       Row(
        //         mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        //         children: [
        //           Expanded(
        //             child: Container(color: Colors.red, child: Text('왼쪽 박스')),
        //           ),
        //           Expanded(
        //             child: Container(color: Colors.blue, child: Text('오른쪽 박스')),
        //           ),
        //         ],
        //       ),
        //       Text('세 번째 텍스트'),
        //     ],
        //   ),
        // ),
      ),
    );
  }
}

Widget myWidget = Container(
  width: 200,
  height: 400,
  color: Colors.amber,
  //child: Text('Hello Flutter'),
  child: Column(
    children: [
      Text(
        'First',
        style: TextStyle(
          backgroundColor: Colors.red,
          color: Colors.white,
          height: 3,
        ),
      ),
      Text('Second'),
      Image(
        image: AssetImage('assets/images/picture2.png'),
        width: 100,
        height: 100,
      ),
      Image.network('https://example.com/image.jpg', width: 200, height: 200),

    ],
  ),
);

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  // This widget is the home page of your application. It is stateful, meaning
  // that it has a State object (defined below) that contains fields that affect
  // how it looks.

  // This class is the configuration for the state. It holds the values (in this
  // case the title) provided by the parent (in this case the App widget) and
  // used by the build method of the State. Fields in a Widget subclass are
  // always marked "final".

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _counter = 0;

  void _incrementCounter() {
    setState(() {
      // This call to setState tells the Flutter framework that something has
      // changed in this State, which causes it to rerun the build method below
      // so that the display can reflect the updated values. If we changed
      // _counter without calling setState(), then the build method would not be
      // called again, and so nothing would appear to happen.
      _counter++;
    });
  }

  @override
  Widget build(BuildContext context) {
    // This method is rerun every time setState is called, for instance as done
    // by the _incrementCounter method above.
    //
    // The Flutter framework has been optimized to make rerunning build methods
    // fast, so that you can just rebuild anything that needs updating rather
    // than having to individually change instances of widgets.
    return Scaffold(
      appBar: AppBar(
        // TRY THIS: Try changing the color here to a specific color (to
        // Colors.amber, perhaps?) and trigger a hot reload to see the AppBar
        // change color while the other colors stay the same.
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        // Here we take the value from the MyHomePage object that was created by
        // the App.build method, and use it to set our appbar title.
        title: Text(widget.title),
      ),
      body: Center(
        // Center is a layout widget. It takes a single child and positions it
        // in the middle of the parent.
        child: Column(
          // Column is also a layout widget. It takes a list of children and
          // arranges them vertically. By default, it sizes itself to fit its
          // children horizontally, and tries to be as tall as its parent.
          //
          // Column has various properties to control how it sizes itself and
          // how it positions its children. Here we use mainAxisAlignment to
          // center the children vertically; the main axis here is the vertical
          // axis because Columns are vertical (the cross axis would be
          // horizontal).
          //
          // TRY THIS: Invoke "debug painting" (choose the "Toggle Debug Paint"
          // action in the IDE, or press "p" in the console), to see the
          // wireframe for each widget.
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            const Text('You have pushed the button this many times:'),
            Text(
              '$_counter',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _incrementCounter,
        tooltip: 'Increment',
        child: const Icon(Icons.add),
      ), // This trailing comma makes auto-formatting nicer for build methods.
    );
  }
}
