import 'package:calendar_sche/components/custom_text_field.dart';
import 'package:calendar_sche/consts/colors.dart';
import 'package:flutter/material.dart';

class ScheduleBottomSheet extends StatefulWidget {
  const ScheduleBottomSheet({super.key});

  @override
  State createState() => _ScheduleBottomSheet();
}

class _ScheduleBottomSheet extends State<ScheduleBottomSheet> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Container(
        height: MediaQuery.of(context).size.height / 2,
        color: Colors.white,
        child: Padding(
          padding: const EdgeInsets.only(left: 8, right: 8, top: 8),
          child: Column(
            children: [
              Row(
                children: [
                  Expanded(
                    child: CustomTextField(label: '시작 시간', isTime: true),
                  ),
                  const SizedBox(width: 16.0),
                  Expanded(
                    child: CustomTextField(label: '종료 시간', isTime: true),
                  ),
                ],
              ),
              SizedBox(height: 8.0),
              Expanded(child: CustomTextField(label: '내용', isTime: false)),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: onSavePressed,
                  style: ElevatedButton.styleFrom(
                    foregroundColor: PRIMARY_COLOR,
                  ),
                  child: Text('저장'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void onSavePressed() {}
}
