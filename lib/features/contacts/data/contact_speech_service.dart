import 'package:speech_to_text/speech_recognition_error.dart';
import 'package:speech_to_text/speech_recognition_result.dart';
import 'package:speech_to_text/speech_to_text.dart';

class ContactSpeechService {
  ContactSpeechService({
    SpeechToText? speechToText,
  }) : _speechToText = speechToText ?? SpeechToText();

  final SpeechToText _speechToText;

  bool get isListening => _speechToText.isListening;

  Future<bool> get hasPermission => _speechToText.hasPermission;

  Future<List<LocaleName>> locales() {
    return _speechToText.locales();
  }

  Future<LocaleName?> systemLocale() {
    return _speechToText.systemLocale();
  }

  Future<bool> initialize({
    required void Function(String status) onStatus,
    required void Function(SpeechRecognitionError error) onError,
  }) {
    return _speechToText.initialize(
      onStatus: onStatus,
      onError: onError,
      debugLogging: false,
    );
  }

  Future<void> listen({
    required void Function(SpeechRecognitionResult result) onResult,
    required Duration listenFor,
    required Duration pauseFor,
    String? localeId,
  }) {
    return _speechToText.listen(
      onResult: onResult,
      listenFor: listenFor,
      pauseFor: pauseFor,
      localeId: localeId,
      partialResults: true,
      listenMode: ListenMode.dictation,
    );
  }

  Future<void> stop() {
    return _speechToText.stop();
  }

  Future<void> cancel() {
    return _speechToText.cancel();
  }
}
