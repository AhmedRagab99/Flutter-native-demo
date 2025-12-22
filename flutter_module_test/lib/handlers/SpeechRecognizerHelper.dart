import 'package:speech_to_text/speech_to_text.dart';

class SpeechRecognizerHelper {
  static final SpeechToText _speech = SpeechToText();

  static Future<void> startListening({
    required Function(String text) onResult,
    required Function(String error) onError,
  }) async {
    final available = await _speech.initialize(
      onError: (e) => onError(e.errorMsg),
    );

    if (!available) {
      onError("Speech recognition not available");
      return;
    }

    await _speech.listen(
      onResult: (result) {
        if (result.finalResult) {
          onResult(result.recognizedWords);
          _speech.stop();
        }
      },
      listenOptions: SpeechListenOptions(
        partialResults: true,
        listenMode: ListenMode.search,
        enableHapticFeedback: true,
      ),
    );
  }

  static void stop() {
    _speech.stop();
  }
}
