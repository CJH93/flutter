import 'package:calendar_sche/components/main_calendar.dart';
import 'package:calendar_sche/components/schedule_bottom_sheet.dart';
import 'package:calendar_sche/components/schedule_card.dart';
import 'package:calendar_sche/components/today_banner.dart';
import 'package:calendar_sche/consts/colors.dart';
import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  DateTime selectedDate = DateTime.utc(
    DateTime.now().year,
    DateTime.now().month,
    DateTime.now().day,
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        backgroundColor: PRIMARY_COLOR,
        onPressed: () {
          showModalBottomSheet(
            context: context,
            builder: (context) => ScheduleBottomSheet(),
            isDismissible: true,
          );
        },
        child: Icon(Icons.add),
      ),
      body: SafeArea(
        child: Column(
          children: [
            MainCalendar(
              selectedDate: selectedDate,
              onDaySelected: onDaySelected,
            ),
            SizedBox(height: 8.0),
            TodayBanner(selectedDate: selectedDate, count: 0),
            SizedBox(height: 8.0),
            ScheduleCard(startTime: 12, endTime: 14, content: '프로그래밍 공부'),
          ],
        ),
      ),
    );
  }

  void onDaySelected(DateTime selectedDay, DateTime focusedDay) {
    setState(() {
      selectedDate = selectedDay;
      print(selectedDate);
    });
  }
}
