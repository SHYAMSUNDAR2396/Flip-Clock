import 'package:audioplayers/audioplayers.dart';
import 'package:vibration/vibration.dart';

class FeedbackManager {
  static final AudioPlayer _tickPlayer = AudioPlayer();
  static final AudioPlayer _alarmPlayer = AudioPlayer();
  
  static bool _soundEnabled = true;
  static bool _hapticsEnabled = true;

  static void updateSettings(bool sound, bool haptic) {
    _soundEnabled = sound;
    _hapticsEnabled = haptic;
  }

  static Future<void> playTick() async {
    if (_soundEnabled) {
      if (_tickPlayer.state == PlayerState.playing) {
        await _tickPlayer.stop();
      }
      await _tickPlayer.play(AssetSource('sounds/tick.wav'));
    }
  }

  static Future<void> playAlarm() async {
    if (_soundEnabled) {
      if (_alarmPlayer.state == PlayerState.playing) {
        await _alarmPlayer.stop();
      }
      await _alarmPlayer.play(AssetSource('sounds/alarm.wav'));
    }
    if (_hapticsEnabled) {
      bool? hasVibrator = await Vibration.hasVibrator();
      if (hasVibrator ?? false) {
        Vibration.vibrate(pattern: [0, 500, 200, 500, 200, 1000]);
      }
    }
  }

  static Future<void> playHapticLight() async {
    if (_hapticsEnabled) {
      bool? hasVibrator = await Vibration.hasVibrator();
      if (hasVibrator ?? false) {
        Vibration.vibrate(duration: 50);
      }
    }
  }
  
  static Future<void> playHapticMedium() async {
    if (_hapticsEnabled) {
      bool? hasVibrator = await Vibration.hasVibrator();
      if (hasVibrator ?? false) {
        Vibration.vibrate(duration: 100);
      }
    }
  }
}
