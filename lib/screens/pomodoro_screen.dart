import 'dart:async';
import 'package:flutter/material.dart';
import '../widgets/flip_card.dart';
import '../utils/responsive_layout.dart';

enum PomodoroState { idle, running, paused, breakMode }
enum SessionType { focus, shortBreak, longBreak }

class PomodoroScreen extends StatefulWidget {
  const PomodoroScreen({super.key});

  @override
  State<PomodoroScreen> createState() => _PomodoroScreenState();
}

class _PomodoroScreenState extends State<PomodoroScreen> {
  Timer? _timer;
  PomodoroState _state = PomodoroState.idle;
  SessionType _sessionType = SessionType.focus;
  
  int _remainingSeconds = 25 * 60;
  int _completedSessions = 0;

  final int _focusDuration = 25 * 60;
  final int _shortBreakDuration = 5 * 60;
  final int _longBreakDuration = 15 * 60;

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _setSession(SessionType type) {
    setState(() {
      _sessionType = type;
      _state = PomodoroState.idle;
      _timer?.cancel();
      switch (type) {
        case SessionType.focus:
          _remainingSeconds = _focusDuration;
          break;
        case SessionType.shortBreak:
          _remainingSeconds = _shortBreakDuration;
          break;
        case SessionType.longBreak:
          _remainingSeconds = _longBreakDuration;
          break;
      }
    });
  }

  void _startTimer() {
    setState(() {
      _state = _sessionType == SessionType.focus ? PomodoroState.running : PomodoroState.breakMode;
    });
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() {
        if (_remainingSeconds > 0) {
          _remainingSeconds--;
        } else {
          _timer?.cancel();
          _onSessionComplete();
        }
      });
    });
  }

  void _pauseTimer() {
    setState(() {
      _state = PomodoroState.paused;
    });
    _timer?.cancel();
  }

  void _resetTimer() {
    _setSession(_sessionType);
  }

  void _onSessionComplete() {
    // Soft chime placeholder - will use vibration or print since audioplayers loading might fail if assets are absent
    // For now, simple transition
    if (_sessionType == SessionType.focus) {
      _completedSessions++;
      if (_completedSessions % 4 == 0) {
        _setSession(SessionType.longBreak);
      } else {
        _setSession(SessionType.shortBreak);
      }
    } else {
      _setSession(SessionType.focus);
    }
    setState(() {
      _state = PomodoroState.idle;
    });
  }

  @override
  Widget build(BuildContext context) {
    String mm = (_remainingSeconds ~/ 60).toString().padLeft(2, '0');
    String ss = (_remainingSeconds % 60).toString().padLeft(2, '0');
    
    double progress = 1.0 - (_remainingSeconds / _getDurationForCurrentSession());

    final size = MediaQuery.of(context).size;
    final double cardHeight = size.height * 0.45;
    final double cardWidth = cardHeight * 0.85;

    return Container(
      color: const Color(0xFF000000), // stage surface pitch dark
      child: Column(
        children: [
          Expanded(
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _buildChip('FOCUS', SessionType.focus),
                      SizedBox(width: 8.s(context)),
                      _buildChip('SHORT BREAK', SessionType.shortBreak),
                      SizedBox(width: 8.s(context)),
                      _buildChip('LONG BREAK', SessionType.longBreak),
                    ],
                  ),
                  SizedBox(height: 48.s(context)),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      FlipCard(value: mm, width: cardWidth, height: cardHeight),
                      SizedBox(width: cardWidth * 0.1),
                      FlipCard(value: ss, width: cardWidth, height: cardHeight),
                    ],
                  ),
                  SizedBox(height: 48.s(context)),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _buildActionButton(),
                      SizedBox(width: 16.s(context)),
                      OutlinedButton(
                        onPressed: _resetTimer,
                        style: OutlinedButton.styleFrom(
                          foregroundColor: const Color(0xFFC6C6C6), side: const BorderSide(color: Color(0xFF474747)),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(32)),
                          padding: EdgeInsets.symmetric(horizontal: 24.s(context), vertical: 16.s(context)),
                        ),
                        child: Text(
                          'RESET', 
                          style: Theme.of(context).textTheme.labelMedium?.copyWith(fontSize: 14.s(context))
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 32.s(context)),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(4, (index) {
                      return Container(
                        margin: EdgeInsets.symmetric(horizontal: 4.s(context)),
                        width: 8.s(context),
                        height: 8.s(context),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: index < (_completedSessions % 4) ? const Color(0xFFFFFFFF) : const Color(0xFF333333),
                        ),
                      );
                    }),
                  ),
                ],
              ),
            ),
          ),
          LinearProgressIndicator(
            value: _state == PomodoroState.idle ? 0 : progress,
            backgroundColor: const Color(0xFF0E0E0E),
            valueColor: AlwaysStoppedAnimation<Color>(
                _sessionType == SessionType.focus ? const Color(0xFFFFFFFF) : const Color(0xFF888888)
            ),
            minHeight: 4,
          ),
        ],
      ),
    );
  }

  Widget _buildChip(String label, SessionType type) {
    bool isSelected = _sessionType == type;
    return GestureDetector(
      onTap: () => _setSession(type),
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 16.s(context), vertical: 8.s(context)),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFF2A2A2A) : Colors.transparent,
          borderRadius: BorderRadius.circular(16.s(context)),
          border: isSelected ? null : Border.all(color: const Color(0xFF1F1F1F)),
        ),
        child: Text(
          label,
          style: Theme.of(context).textTheme.labelMedium?.copyWith(
            color: isSelected ? const Color(0xFFFFFFFF) : const Color(0xFF888888),
            fontSize: 14.s(context),
          ),
        ),
      ),
    );
  }

  Widget _buildActionButton() {
    String label = 'START';
    if (_state == PomodoroState.running || _state == PomodoroState.breakMode) {
      label = 'PAUSE';
    } else if (_state == PomodoroState.paused) {
      label = 'RESUME';
    }

    return ElevatedButton(
      onPressed: (_state == PomodoroState.running || _state == PomodoroState.breakMode) ? _pauseTimer : _startTimer,
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color(0xFFFFFFFF),
        foregroundColor: const Color(0xFF000000),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(32)),
        padding: EdgeInsets.symmetric(horizontal: 32.s(context), vertical: 16.s(context)),
      ),
      child: Text(
        label, 
        style: Theme.of(context).textTheme.labelMedium?.copyWith(
          color: const Color(0xFF000000),
          fontSize: 14.s(context),
        )
      ),
    );
  }

  int _getDurationForCurrentSession() {
    switch (_sessionType) {
      case SessionType.focus: return _focusDuration;
      case SessionType.shortBreak: return _shortBreakDuration;
      case SessionType.longBreak: return _longBreakDuration;
    }
  }
}
