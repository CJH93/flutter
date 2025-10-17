import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: Text('My Widget')),
        body: MyWidget(),
      ),
    );
  }
}

class MyWidget extends StatefulWidget {
  @override
  State createState() => _MyWidget();
}

class _MyWidget extends State<MyWidget> with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: Duration(seconds: 1),
    );

    _animation = Tween<double>(begin: 0, end: 1).animate(_animationController);
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        if (_animationController.status != AnimationStatus.forward) {
          _animationController.reset();

          Future.delayed(
            Duration(microseconds: 1000),
            () => _animationController.forward(),
          );
        }
      },
      child: AnimatedBuilder(
        animation: _animation,
        builder: (context, chilid) {
          return AnimatedContainer(
            duration: Duration(seconds: 1),
            width: _animation.value * 50 + 50,
            height: _animation.value * 50 + 50,
            color: Colors.blue,
          );
        },
      ),
    );
  }
}
