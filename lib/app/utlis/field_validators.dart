import 'package:flutter/widgets.dart';

class FieldValidators {

  /// Validates nothing.
  static FormFieldValidator<String> none() => (value) {return null;};

  /// Validates minimum length of the field
  static FormFieldValidator<String> minLength(int length, {
    String? errorText,
  }) => (value) {
    if (value == null || value.trim().isEmpty) {
      return errorText ?? 'This field is required';
    }
    if (value.trim().length < length) {
      return errorText ?? 'Must be at least $length characters';
    }
    return null;
  };

  /// Validates whether the field is a valid email.
  static FormFieldValidator<String> email({
    String? errorText,
  }) => (value) {
    final regex = RegExp(r'^[\w-\.\+]+@([\w-]+\.)+[\w-]{2,4}$');
    if (value == null || value.trim().isEmpty) return errorText ?? 'Email is required';
    return regex.hasMatch(value.trim()) ? null : errorText ?? 'Enter a valid email';
  };

  /// Validates whether the field is a valid password.
  /// Minimum 8 characters, includes at least one letter, number, and special character.
  static FormFieldValidator<String> password({
    String? errorText,
  }) => (value) {
    final regex = RegExp(r'^(?=.*[A-Za-z])(?=.*\d)(?=.*[@$!%*#?&])[A-Za-z\d@$!%*?&]{8,}$');
    if (value == null || value.trim().isEmpty) return errorText ?? 'Password is required';
    return regex.hasMatch(value.trim()) ? null : errorText ?? 'Weak password';
  };

  /// Validates whether the field is a valid phone number.
  static FormFieldValidator<String> phoneNumber({
    String? errorText,
  }) => (value) {
    final regex = RegExp(r'^\+?[0-9]{7,15}$');
    if (value == null || value.trim().isEmpty) return errorText ?? 'Phone number is required';
    return regex.hasMatch(value.trim()) ? null : errorText ?? 'Enter a valid phone number';
  };

  /// Validates whether the field is a valid Bangladeshi phone number.
  static FormFieldValidator<String> bdPhoneNumber({
    String? errorText,
  }) => (value) {
    final regex = RegExp(r'^(?:\+88|88)?01[3-9]\d{8}$');
    if (value == null || value.trim().isEmpty) return errorText ?? 'Phone number is required';
    return regex.hasMatch(value.trim()) ? null : errorText ?? 'Invalid BD phone number';
  };

  /// Validates required fields.
  static FormFieldValidator<String> required({
    String? errorText,
  }) => (value) => (value == null || value.trim().isEmpty) ? errorText ?? 'This field is required' : null;

  /// Combines multiple validators into one
  static FormFieldValidator<T> compose<T>(List<FormFieldValidator<T>> validators) => (value) {
    for (final validator in validators) {
      final result = validator(value);
      if (result != null) return result;
    }
    return null;
  };
}
