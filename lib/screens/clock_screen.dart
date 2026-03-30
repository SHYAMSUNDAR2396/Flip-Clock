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

    final size = MediaQuery.of(context).size;
    final gap = 16.0;
    final padding = 32.0;

    // Expand perfectly into the available space
    final double cardWidth = (size.width - (padding * 2) - gap) / 2;
    final double cardHeight = size.height - (padding * 2);

    return Container(
      color: const Color(0xFF000000), // stage surface pitch dark
      child: Center(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            FlipCard(value: hh, width: cardWidth, height: cardHeight),
            SizedBox(width: gap),
            FlipCard(value: mm, width: cardWidth, height: cardHeight),
          ],
        ),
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
