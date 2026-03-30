import 'dart:async';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../widgets/flip_card.dart';
import '../utils/time_formatter.dart';
import '../utils/responsive_layout.dart';

class StopwatchScreen extends StatefulWidget {
  const StopwatchScreen({super.key});

  @override
  State<StopwatchScreen> createState() => _StopwatchScreenState();
}

class _StopwatchScreenState extends State<StopwatchScreen> {
  final Stopwatch _stopwatch = Stopwatch();
  Timer? _timer;
  final List<Duration> _laps = [];

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _startStop() {
    if (_stopwatch.isRunning) {
      _stopwatch.stop();
      _timer?.cancel();
    } else {
      _stopwatch.start();
      _timer = Timer.periodic(const Duration(milliseconds: 10), (timer) {
        if (mounted) setState(() {});
      });
    }
    setState(() {});
  }

  void _lapOrReset() {
    setState(() {
      if (_stopwatch.isRunning) {
        _laps.insert(0, _stopwatch.elapsed);
      } else {
        _stopwatch.reset();
        _laps.clear();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    Duration elapsed = _stopwatch.elapsed;
    String mm = (elapsed.inMinutes % 60).toString().padLeft(2, '0');
    String ss = (elapsed.inSeconds % 60).toString().padLeft(2, '0');
    String cs = ((elapsed.inMilliseconds % 1000) ~/ 10).toString().padLeft(2, '0');

    Duration lapBase = _laps.isNotEmpty ? _laps.first : Duration.zero;
    Duration currentLap = _stopwatch.isRunning ? elapsed - lapBase : (_laps.isNotEmpty ? _stopwatch.elapsed - lapBase : elapsed);

    final size = MediaQuery.of(context).size;
    final double mainCardHeight = size.height * 0.42;
    final double mainCardWidth = mainCardHeight * 0.85;
    final double smallCardHeight = mainCardHeight * 0.7;
    final double smallCardWidth = smallCardHeight * 0.85;

    return Container(
      color: const Color(0xFF000000), // stage surface pitch dark
      child: Row(
        children: [
          Expanded(
            flex: 3,
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      FlipCard(value: mm, width: mainCardWidth, height: mainCardHeight),
                      SizedBox(width: mainCardWidth * 0.1),
                      FlipCard(value: ss, width: mainCardWidth, height: mainCardHeight),
                      SizedBox(width: mainCardWidth * 0.1),
                      FlipCard(value: cs, width: smallCardWidth, height: smallCardHeight),
                    ],
                  ),
                  SizedBox(height: 64.s(context)),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _buildCircleButton(
                        label: _stopwatch.isRunning ? 'LAP' : 'RESET',
                        onPressed: (_stopwatch.isRunning || _stopwatch.elapsedMilliseconds > 0) ? _lapOrReset : null,
                        isPrimary: false,
                        context: context,
                      ),
                      SizedBox(width: 32.s(context)),
                      _buildCircleButton(
                        label: _stopwatch.isRunning ? 'STOP' : 'START',
                        onPressed: _startStop,
                        isPrimary: true,
                        context: context,
                      ),
                    ],
                  )
                ],
              ),
            ),
          ),
          Container(width: 1, color: const Color(0xFF1F1F1F)),
          Expanded(
            flex: 2,
            child: Container(
              padding: EdgeInsets.symmetric(vertical: 24.s(context), horizontal: 16.s(context)),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('LAPS', style: Theme.of(context).textTheme.labelMedium?.copyWith(fontSize: 14.s(context))),
                  SizedBox(height: 16.s(context)),
                  Expanded(
                    child: ListView.builder(
                      itemCount: _laps.length + (_stopwatch.isRunning ? 1 : 0),
                      itemBuilder: (context, index) {
                        int lapNumber = _laps.length - index + (_stopwatch.isRunning ? 1 : 0);
                        Duration lapTime;
                        Duration totalTime;
                        
                        if (_stopwatch.isRunning && index == 0) {
                           lapTime = currentLap;
                           totalTime = elapsed;
                        } else {
                           int lapIndex = _stopwatch.isRunning ? index - 1 : index;
                           totalTime = _laps[lapIndex];
                           Duration previous = (lapIndex + 1 < _laps.length) ? _laps[lapIndex+1] : Duration.zero;
                           lapTime = totalTime - previous;
                        }

                        return Container(
                          margin: EdgeInsets.only(bottom: 8.s(context)),
                          padding: EdgeInsets.symmetric(horizontal: 16.s(context), vertical: 12.s(context)),
                          decoration: BoxDecoration(
                            color: const Color(0xFF1E1E1E),
                            borderRadius: BorderRadius.circular(12.s(context)),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'Lap $lapNumber',
                                style: Theme.of(context).textTheme.labelMedium?.copyWith(
                                  color: index == 0 && _stopwatch.isRunning ? const Color(0xFFE2E2E2) : const Color(0xFF888888),
                                  fontSize: 14.s(context),
                                ),
                              ),
                              Text(
                                TimeFormatter.formatMilliseconds(lapTime),
                                style: GoogleFonts.plusJakartaSans(
                                  color: const Color(0xFFE2E2E2),
                                  fontWeight: FontWeight.w600,
                                  fontSize: 16.s(context),
                                ),
                              )
                            ],
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          )
        ],
      ),
    );
  }

  Widget _buildCircleButton({required String label, required VoidCallback? onPressed, required bool isPrimary, required BuildContext context}) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        width: 80.s(context),
        height: 80.s(context),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: isPrimary ? const Color(0xFFFFFFFF) : Colors.transparent,
          border: isPrimary ? null : Border.all(color: const Color(0xFF474747), width: 2),
        ),
        alignment: Alignment.center,
        child: Text(
          label,
          style: Theme.of(context).textTheme.labelMedium?.copyWith(
            color: isPrimary ? const Color(0xFF000000) : (onPressed == null ? const Color(0xFF333333) : const Color(0xFFFFFFFF)),
            fontWeight: FontWeight.bold,
            fontSize: 14.s(context),
          ),
        ),
      ),
    );
  }
}
