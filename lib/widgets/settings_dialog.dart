import 'package:flutter/material.dart';
import '../main.dart'; // To access settingsProvider

class SettingsDialog extends StatelessWidget {
  const SettingsDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: const Color(0xFF1E1E1E),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: const BorderSide(color: Color(0xFF474747), width: 1),
      ),
      child: Container(
        padding: const EdgeInsets.all(24),
        width: 400,
        child: ListenableBuilder(
          listenable: settingsProvider,
          builder: (context, child) {
            return Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('SETTINGS', style: Theme.of(context).textTheme.displayLarge?.copyWith(fontSize: 24)),
                const SizedBox(height: 24),
                _buildSwitchTile(
                  context,
                  title: '24-HOUR FORMAT',
                  value: settingsProvider.use24HourFormat,
                  onChanged: (v) => settingsProvider.toggle24HourFormat(v),
                ),
                _buildSwitchTile(
                  context,
                  title: 'MECHANICAL SOUNDS',
                  value: settingsProvider.soundEnabled,
                  onChanged: (v) => settingsProvider.toggleSound(v),
                ),
                _buildSwitchTile(
                  context,
                  title: 'HAPTIC FEEDBACK',
                  value: settingsProvider.hapticsEnabled,
                  onChanged: (v) => settingsProvider.toggleHaptics(v),
                ),
                const SizedBox(height: 16),
                const Divider(color: Color(0xFF333333)),
                const SizedBox(height: 16),
                Text('POMODORO DURATIONS', style: Theme.of(context).textTheme.labelMedium),
                const SizedBox(height: 16),
                _buildDurationRow(context, 'FOCUS', settingsProvider.pomodoroFocusMinutes, (v) => settingsProvider.updatePomodoroSettings(focus: v)),
                _buildDurationRow(context, 'SHORT BREAK', settingsProvider.pomodoroShortBreakMinutes, (v) => settingsProvider.updatePomodoroSettings(shortBreak: v)),
                _buildDurationRow(context, 'LONG BREAK', settingsProvider.pomodoroLongBreakMinutes, (v) => settingsProvider.updatePomodoroSettings(longBreak: v)),
                const SizedBox(height: 24),
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                    onPressed: () => Navigator.of(context).pop(),
                    style: TextButton.styleFrom(foregroundColor: const Color(0xFFFFFFFF)),
                    child: Text('CLOSE', style: Theme.of(context).textTheme.labelMedium?.copyWith(color: const Color(0xFFFFFFFF))),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildSwitchTile(BuildContext context, {required String title, required bool value, required ValueChanged<bool> onChanged}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title, style: Theme.of(context).textTheme.labelMedium?.copyWith(color: const Color(0xFFE2E2E2))),
          Switch(
            value: value,
            onChanged: onChanged,
            activeColor: const Color(0xFFFFFFFF),
            activeTrackColor: const Color(0xFF474747),
            inactiveTrackColor: const Color(0xFF0E0E0E),
            inactiveThumbColor: const Color(0xFF888888),
          ),
        ],
      ),
    );
  }

  Widget _buildDurationRow(BuildContext context, String label, int value, ValueChanged<int> onChanged) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: Theme.of(context).textTheme.labelMedium?.copyWith(color: const Color(0xFFE2E2E2))),
          Row(
            children: [
              IconButton(onPressed: () => onChanged((value - 1).clamp(1, 60)), icon: const Icon(Icons.remove, color: Color(0xFF888888))),
              Text('$value MIN', style: Theme.of(context).textTheme.labelMedium?.copyWith(color: const Color(0xFFFFFFFF))),
              IconButton(onPressed: () => onChanged((value + 1).clamp(1, 60)), icon: const Icon(Icons.add, color: Color(0xFF888888))),
            ],
          )
        ],
      ),
    );
  }
}
