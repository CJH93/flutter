import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:scheduler/const/colors.dart';

class TodayBanner extends StatelessWidget {
  final DateTime selectedDate;
  final int count;

  const TodayBanner({
    super.key,
    required this.selectedDate,
    required this.count,
  });

  @override
  Widget build(BuildContext context) {
    final textStyle = TextStyle(
      fontWeight: FontWeight.w600,
      color: Colors.white,
      fontSize: 16.0,
    );

    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(8.0),
          topRight: Radius.circular(8.0),
        ),
        color: PRIMARY_COLOR,
      ),
      child: Row(
        children: [
          SizedBox(width: 16.0),
          Text(
            '${selectedDate.year}년 ${selectedDate.month}월 ${selectedDate.day}일',
            style: textStyle,
          ),
          SizedBox(width: 16.0),
          Text('${count}건', style: textStyle),
        ],
      ),
    );
  }
}
