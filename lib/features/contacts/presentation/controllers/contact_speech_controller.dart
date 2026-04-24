import 'dart:async';

import 'package:flutter/material.dart';
import 'package:speech_to_text/speech_recognition_error.dart';
import 'package:speech_to_text/speech_recognition_result.dart';

import '../../data/contact_speech_locale_resolver.dart';
import '../../data/contact_speech_service.dart';
import '../helpers/contact_speech_draft_helper.dart';

class ContactSpeechController extends ChangeNotifier {
  ContactSpeechController({
    ContactSpeechService? speechService,
    ContactSpeechLocaleResolver? localeResolver,
    ContactSpeechDraftHelper? draftHelper,
  })  : _speechService = speechService ?? ContactSpeechService(),
        _localeResolver = localeResolver ?? const ContactSpeechLocaleResolver(),
        _draftHelper = draftHelper ?? const ContactSpeechDraftHelper();

  static const Duration maxListenDuration = Duration(seconds: 60);
  static const Duration pauseDuration = Duration(seconds: 5);

  final ContactSpeechService _speechService;
  final ContactSpeechLocaleResolver _localeResolver;
  final ContactSpeechDraftHelper _draftHelper;

  bool _isInitialized = false;
  bool _isAvailable = false;
  bool _isListening = false;
  String? _errorMessage;
  String _recognizedWords = '';
  String _draftBeforeListening = '';
  String? _activeLocaleId;
  Timer? _listenTimeout;

  bool get isListening => _isListening;
  String? get errorMessage => _errorMessage;

  Future<bool> initialize() async {
    _errorMessage = null;

    try {
      final available = await _speechService.initialize(
        onStatus: _handleStatusChange,
        onError: _handleError,
      );

      _isInitialized = true;
      _isAvailable = available;
      _activeLocaleId = await _loadActiveLocaleId();

      if (!available) {
        _errorMessage =
            'Speech recognition is not available or permission was denied.';
      }

      notifyListeners();
      return available;
    } catch (_) {
      _isInitialized = true;
      _isAvailable = false;
      _errorMessage = 'Failed to initialize speech recognition.';
      notifyListeners();
      return false;
    }
  }

  Future<void> startListening(TextEditingController textController) async {
    if (_isListening) {
      return;
    }

    if (!_isInitialized) {
      final ready = await initialize();
      if (!ready) {
        return;
      }
    }

    if (!_isAvailable) {
      _errorMessage =
          'Speech recognition is not available or permission was denied.';
      notifyListeners();
      return;
    }

    _errorMessage = null;
    _recognizedWords = '';
    _draftBeforeListening = textController.text.trim();
    _isListening = true;
    notifyListeners();

    try {
      await _speechService.listen(
        onResult: (result) => _handleResult(result, textController),
        listenFor: maxListenDuration,
        pauseFor: pauseDuration,
        localeId: _activeLocaleId,
      );
    } catch (_) {
      _isListening = false;
      _errorMessage = 'Failed to start voice input.';
      notifyListeners();
      return;
    }

    _listenTimeout?.cancel();
    _listenTimeout = Timer(
      maxListenDuration,
      () => stopListening(),
    );
  }

  Future<void> stopListening() async {
    _listenTimeout?.cancel();
    _listenTimeout = null;

    if (_speechService.isListening) {
      await _speechService.stop();
    }

    if (_isListening) {
      _isListening = false;
      notifyListeners();
    }
  }

  Future<void> toggleListening(TextEditingController textController) {
    if (_isListening) {
      return stopListening();
    }
    return startListening(textController);
  }

  void clearError() {
    if (_errorMessage == null) {
      return;
    }
    _errorMessage = null;
    notifyListeners();
  }

  void _handleStatusChange(String status) {
    final listening = status == 'listening';
    if (!listening) {
      _listenTimeout?.cancel();
      _listenTimeout = null;
    }
    if (_isListening != listening) {
      _isListening = listening;
      notifyListeners();
    }
  }

  void _handleError(SpeechRecognitionError error) {
    _isListening = false;
    if (error.permanent) {
      _isAvailable = false;
    }
    _errorMessage = error.errorMsg;
    _listenTimeout?.cancel();
    _listenTimeout = null;
    notifyListeners();
  }

  void _handleResult(
    SpeechRecognitionResult result,
    TextEditingController textController,
  ) {
    _recognizedWords = result.recognizedWords.trim();

    textController.text = _draftHelper.buildDraft(
      draftBeforeListening: _draftBeforeListening,
      recognizedWords: _recognizedWords,
    );

    textController.selection = TextSelection.collapsed(
      offset: textController.text.length,
    );

    notifyListeners();
  }

  Future<String?> _loadActiveLocaleId() async {
    final systemLocale = await _speechService.systemLocale();
    final supportedLocales = await _speechService.locales();
    return _localeResolver.resolve(
      systemLocale: systemLocale,
      supportedLocales: supportedLocales,
    );
  }

  @override
  void dispose() {
    _listenTimeout?.cancel();
    _speechService.cancel();
    super.dispose();
  }
}
