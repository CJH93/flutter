import 'package:calendar_scheduler/components/main_calendar.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(Object context) {
    return Scaffold(
      body: SafeArea(child: Column(children: [MainCalendar()])),
    );
  }
}
