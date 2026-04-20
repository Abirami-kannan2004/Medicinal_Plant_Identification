// services/tts_service.dart
import 'package:flutter_tts/flutter_tts.dart';

class TtsService {
  static final TtsService _instance = TtsService._internal();
  factory TtsService() => _instance;
  TtsService._internal();

  final FlutterTts _flutterTts = FlutterTts();
  bool _isInitialized = false;

  Future<void> init() async {
    if (_isInitialized) return;
    await _flutterTts.setVolume(1.0);
    await _flutterTts.setSpeechRate(0.5);
    await _flutterTts.setPitch(1.0);
    _isInitialized = true;
  }

  // Speak plant result in selected language
  Future<void> speakPlantResult({
    required String plantName,
    required String uses,
    required String language, // 'English', 'தமிழ்', 'हिंदी'
  }) async {
    await init();
    await stop();

    switch (language) {
      case 'தமிழ்':
        await _flutterTts.setLanguage('ta-IN');
        await _flutterTts.speak(
          'இந்த தாவரம் $plantName. மருத்துவ பயன்கள்: $uses',
        );
        break;
      case 'हिंदी':
        await _flutterTts.setLanguage('hi-IN');
        await _flutterTts.speak(
          'यह पौधा $plantName है। औषधीय उपयोग: $uses',
        );
        break;
      default: // English
        await _flutterTts.setLanguage('en-IN');
        await _flutterTts.speak(
          'This plant is $plantName. Medicinal uses: $uses',
        );
    }
  }

  Future<void> speakText(String text, String language) async {
    await init();
    await stop();

    switch (language) {
      case 'தமிழ்':
        await _flutterTts.setLanguage('ta-IN');
        break;
      case 'हिंदी':
        await _flutterTts.setLanguage('hi-IN');
        break;
      default:
        await _flutterTts.setLanguage('en-IN');
    }
    await _flutterTts.speak(text);
  }

  Future<void> stop() async {
    await _flutterTts.stop();
  }

  void dispose() {
    _flutterTts.stop();
  }
}
