import 'package:flutter/material.dart';

class AuthCountryOption {
  const AuthCountryOption({
    required this.label,
    required this.code,
    required this.flagCode,
  });

  final String label;
  final String code;
  final String flagCode;
}

class AuthController extends ChangeNotifier {
  AuthController() {
    _otpControllers = List.generate(6, (_) => TextEditingController());
    _otpFocusNodes = List.generate(6, (_) => FocusNode());
  }

  final TextEditingController _phoneController = TextEditingController();
  final FocusNode _phoneFocusNode = FocusNode();
  late final List<TextEditingController> _otpControllers;
  late final List<FocusNode> _otpFocusNodes;
  AuthCountryOption _selectedCountry = countryOptions.first;

  static const List<AuthCountryOption> countryOptions = [
    AuthCountryOption(label: 'US', code: '+1', flagCode: 'US'),
    AuthCountryOption(label: 'ID', code: '+62', flagCode: 'ID'),
    AuthCountryOption(label: 'SG', code: '+65', flagCode: 'SG'),
    AuthCountryOption(label: 'MY', code: '+60', flagCode: 'MY'),
  ];

  TextEditingController get phoneController => _phoneController;
  FocusNode get phoneFocusNode => _phoneFocusNode;
  List<TextEditingController> get otpControllers => _otpControllers;
  List<FocusNode> get otpFocusNodes => _otpFocusNodes;
  AuthCountryOption get selectedCountry => _selectedCountry;
  String get phoneNumber => _phoneController.text;
  String get otpValue => _otpControllers.map((controller) => controller.text).join();

  void onPhoneChanged(String value) {
    notifyListeners();
  }

  void onOtpChanged(int index, String value) {
    if (value.length > 1) {
      final cleaned = value.substring(value.length - 1);
      _otpControllers[index].value = TextEditingValue(
        text: cleaned,
        selection: TextSelection.collapsed(offset: cleaned.length),
      );
    }

    if (_otpControllers[index].text.isNotEmpty && index < _otpFocusNodes.length - 1) {
      _otpFocusNodes[index + 1].requestFocus();
    }

    if (_otpControllers[index].text.isEmpty && index > 0) {
      _otpFocusNodes[index - 1].requestFocus();
    }

    notifyListeners();
  }

  void selectCountry(AuthCountryOption country) {
    if (_selectedCountry == country) {
      return;
    }

    _selectedCountry = country;
    notifyListeners();
  }

  String? validatePhone() {
    if (_phoneController.text.trim().isEmpty) {
      return 'Please enter your phone number first.';
    }

    return null;
  }

  String? validateOtp() {
    if (otpValue.length < 6) {
      return 'Enter the 6-digit OTP code.';
    }

    return null;
  }

  void focusPhone() {
    _phoneFocusNode.requestFocus();
  }

  void focusFirstOtp() {
    _otpFocusNodes.first.requestFocus();
  }

  @override
  void dispose() {
    _phoneController.dispose();
    _phoneFocusNode.dispose();
    for (final controller in _otpControllers) {
      controller.dispose();
    }
    for (final focusNode in _otpFocusNodes) {
      focusNode.dispose();
    }
    super.dispose();
  }
}
