import 'dart:async';
import 'package:flutter/material.dart';
import '../widgets/flip_card.dart';
import '../utils/responsive_layout.dart';

class ClockScreen extends StatefulWidget {
  const ClockScreen({super.key});

  @override
  State<ClockScreen> createState() => _ClockScreenState();
}

class _ClockScreenState extends State<ClockScreen> {
  late Timer _timer;
  late DateTime _currentTime;

  @override
  void initState() {
    super.initState();
    _currentTime = DateTime.now();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (mounted) {
        setState(() {
          _currentTime = DateTime.now();
        });
      }
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    int hour = _currentTime.hour;
    String amPm = hour >= 12 ? 'PM' : 'AM';
    hour = hour > 12 ? hour - 12 : (hour == 0 ? 12 : hour);
    
    String hh = hour.toString().padLeft(2, '0');
    String mm = _currentTime.minute.toString().padLeft(2, '0');
    String ss = _currentTime.second.toString().padLeft(2, '0');

    String dayString = _getWeekday(_currentTime.weekday);
    String dateString = '${_currentTime.month.toString().padLeft(2, '0')} / ${_currentTime.day.toString().padLeft(2, '0')} / ${_currentTime.year}';

    return Container(
      color: const Color(0xFF000000), // stage surface pitch dark
      child: Stack(
        children: [
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    FlipCard(value: hh, width: 140.s(context), height: 160.s(context)),
                    SizedBox(width: 16.s(context)),
                    FlipCard(value: mm, width: 140.s(context), height: 160.s(context)),
                  ],
                ),
                SizedBox(height: 32.s(context)),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      amPm,
                      style: Theme.of(context).textTheme.labelMedium?.copyWith(
                        fontSize: 14.s(context),
                      ),
                    ),
                    SizedBox(width: 24.s(context)),
                    Text(
                      '$dayString  ·  $dateString',
                      style: Theme.of(context).textTheme.labelMedium?.copyWith(
                        color: const Color(0xFF888888),
                        fontSize: 14.s(context),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Positioned(
            left: 32.s(context),
            bottom: 32.s(context),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.baseline,
              textBaseline: TextBaseline.alphabetic,
              children: [
                Text(
                  ss,
                  style: Theme.of(context).textTheme.displayLarge?.copyWith(
                    fontSize: 40.s(context), 
                    color: const Color(0xFFC6C6C6)
                  ),
                ),
                SizedBox(width: 8.s(context)),
                Text(
                  'SEC',
                  style: Theme.of(context).textTheme.labelMedium?.copyWith(
                    color: const Color(0xFF888888),
                    fontSize: 14.s(context),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  String _getWeekday(int weekday) {
    switch (weekday) {
      case 1: return 'MON';
      case 2: return 'TUE';
      case 3: return 'WED';
      case 4: return 'THU';
      case 5: return 'FRI';
      case 6: return 'SAT';
      case 7: return 'SUN';
      default: return '';
    }
  }
}
