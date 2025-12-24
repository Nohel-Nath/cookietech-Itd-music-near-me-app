import 'package:flutter/foundation.dart';

/// Controller for managing country-specific phone number validation
class PhoneValidationController {
  String _selectedCountryCode = '+1';
  String _phoneNumber = '';
  
  String get selectedCountryCode => _selectedCountryCode;
  String get phoneNumber => _phoneNumber;
  String get fullPhoneNumber => '$_selectedCountryCode$_phoneNumber';

  /// Country-specific validation rules
  static const Map<String, PhoneValidationRule> _validationRules = {
    // North America
    '+1': PhoneValidationRule(
      minLength: 10,
      maxLength: 10,
      pattern: r'^\d{10}$',
      format: '(XXX) XXX-XXXX',
      example: '(555) 123-4567',
    ),
    
    // United Kingdom
    '+44': PhoneValidationRule(
      minLength: 10,
      maxLength: 11,
      pattern: r'^\d{10,11}$',
      format: 'XXXX XXX XXXX',
      example: '7911 123456',
    ),
    
    // Bangladesh
    '+880': PhoneValidationRule(
      minLength: 10,
      maxLength: 10,
      pattern: r'^1[3-9]\d{8}$',
      format: '1XXX-XXXXXX',
      example: '1712-345678',
    ),
    
    // India
    '+91': PhoneValidationRule(
      minLength: 10,
      maxLength: 10,
      pattern: r'^[6-9]\d{9}$',
      format: 'XXXXX-XXXXX',
      example: '98765-43210',
    ),
    
    // Australia
    '+61': PhoneValidationRule(
      minLength: 9,
      maxLength: 9,
      pattern: r'^[4-5]\d{8}$',
      format: 'XXX XXX XXX',
      example: '412 345 678',
    ),
    
    // Germany
    '+49': PhoneValidationRule(
      minLength: 10,
      maxLength: 12,
      pattern: r'^\d{10,12}$',
      format: 'XXX XXXXXXXX',
      example: '151 12345678',
    ),
    
    // France
    '+33': PhoneValidationRule(
      minLength: 9,
      maxLength: 9,
      pattern: r'^[67]\d{8}$',
      format: 'XX XX XX XX XX',
      example: '06 12 34 56 78',
    ),
    
    // Japan
    '+81': PhoneValidationRule(
      minLength: 10,
      maxLength: 11,
      pattern: r'^[789]0\d{8,9}$',
      format: 'XXX-XXXX-XXXX',
      example: '90-1234-5678',
    ),
    
    // China
    '+86': PhoneValidationRule(
      minLength: 11,
      maxLength: 11,
      pattern: r'^1[3-9]\d{9}$',
      format: 'XXX XXXX XXXX',
      example: '138 0013 8000',
    ),
    
    // Brazil
    '+55': PhoneValidationRule(
      minLength: 10,
      maxLength: 11,
      pattern: r'^[1-9]\d{8,9}$',
      format: '(XX) XXXXX-XXXX',
      example: '(11) 99999-9999',
    ),
    
    // UAE
    '+971': PhoneValidationRule(
      minLength: 9,
      maxLength: 9,
      pattern: r'^5[0-9]\d{7}$',
      format: 'XX XXX XXXX',
      example: '50 123 4567',
    ),
    
    // Saudi Arabia
    '+966': PhoneValidationRule(
      minLength: 9,
      maxLength: 9,
      pattern: r'^5[0-9]\d{7}$',
      format: 'XX XXX XXXX',
      example: '50 123 4567',
    ),
    
    // Pakistan
    '+92': PhoneValidationRule(
      minLength: 10,
      maxLength: 10,
      pattern: r'^3[0-9]\d{8}$',
      format: 'XXX XXXXXXX',
      example: '300 1234567',
    ),
    
    // Turkey
    '+90': PhoneValidationRule(
      minLength: 10,
      maxLength: 10,
      pattern: r'^5[0-9]\d{8}$',
      format: 'XXX XXX XX XX',
      example: '532 123 45 67',
    ),
    
    // South Korea
    '+82': PhoneValidationRule(
      minLength: 10,
      maxLength: 11,
      pattern: r'^1[0-9]\d{7,8}$',
      format: 'XXX-XXXX-XXXX',
      example: '10-1234-5678',
    ),
  };

  /// Updates the selected country code
  void updateCountryCode(String countryCode) {
    _selectedCountryCode = countryCode;
  }

  /// Updates the phone number
  void updatePhoneNumber(String phoneNumber) {
    _phoneNumber = phoneNumber;
  }

  /// Gets the validation rule for the current country
  PhoneValidationRule? get currentValidationRule => _validationRules[_selectedCountryCode];

  /// Validates the current phone number based on country-specific rules
  String? validatePhoneNumber() {
    if (_phoneNumber.isEmpty) {
      return 'Phone number is required';
    }

    final rule = currentValidationRule;
    if (rule == null) {
      // Fallback validation for unsupported countries
      if (_phoneNumber.length < 7) {
        return 'Please enter a valid phone number';
      }
      return null;
    }

    // Length validation
    if (_phoneNumber.length < rule.minLength) {
      return 'Phone number must be at least ${rule.minLength} digits';
    }

    if (_phoneNumber.length > rule.maxLength) {
      return 'Phone number must not exceed ${rule.maxLength} digits';
    }

    // Pattern validation
    final regex = RegExp(rule.pattern);
    if (!regex.hasMatch(_phoneNumber)) {
      return 'Invalid phone number format. Example: ${rule.example}';
    }

    return null;
  }

  /// Gets formatted hint text for the current country
  String getHintText() {
    final rule = currentValidationRule;
    if (rule != null) {
      return 'Enter phone number (${rule.format})';
    }
    return 'Enter phone number';
  }

  /// Gets example phone number for the current country
  String? getExampleNumber() {
    return currentValidationRule?.example;
  }

  /// Checks if the current phone number is valid
  bool get isValid => validatePhoneNumber() == null;

  /// Gets country-specific information
  String getCountryInfo() {
    final rule = currentValidationRule;
    if (rule != null) {
      return 'Format: ${rule.format}, Example: ${rule.example}';
    }
    return 'General format: minimum 7 digits';
  }
}

/// Data class for country-specific phone validation rules
@immutable
class PhoneValidationRule {
  final int minLength;
  final int maxLength;
  final String pattern;
  final String format;
  final String example;

  const PhoneValidationRule({
    required this.minLength,
    required this.maxLength,
    required this.pattern,
    required this.format,
    required this.example,
  });

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is PhoneValidationRule &&
          runtimeType == other.runtimeType &&
          minLength == other.minLength &&
          maxLength == other.maxLength &&
          pattern == other.pattern &&
          format == other.format &&
          example == other.example;

  @override
  int get hashCode =>
      minLength.hashCode ^
      maxLength.hashCode ^
      pattern.hashCode ^
      format.hashCode ^
      example.hashCode;

  @override
  String toString() {
    return 'PhoneValidationRule{minLength: $minLength, maxLength: $maxLength, '
        'pattern: $pattern, format: $format, example: $example}';
  }
}
