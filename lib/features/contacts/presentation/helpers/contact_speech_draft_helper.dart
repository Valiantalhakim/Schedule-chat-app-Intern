class ContactSpeechDraftHelper {
  const ContactSpeechDraftHelper();

  String buildDraft({
    required String draftBeforeListening,
    required String recognizedWords,
  }) {
    if (recognizedWords.isEmpty) {
      return draftBeforeListening;
    }

    if (draftBeforeListening.isEmpty) {
      return recognizedWords;
    }

    return '$draftBeforeListening $recognizedWords';
  }
}
