import 'package:calendar_sche/consts/colors.dart';
import 'package:flutter/material.dart';

class TodayBanner extends StatelessWidget {
  TodayBanner({required this.selectedDate, required this.count});

  final DateTime selectedDate;
  final int count;

  @override
  Widget build(BuildContext context) {
    final textStyle = TextStyle(
      fontWeight: FontWeight.w600,
      color: Colors.white,
    );

    return Container(
      color: PRIMARY_COLOR,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 16.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              '${selectedDate.year}년 ${selectedDate.month}월 ${selectedDate.day}일',
              style: textStyle,
            ),
            Text('$count개', style: textStyle),
          ],
        ),
      ),
    );
  }
}
