
import 'package:music_near_me/app/presentation/shared/widget/custom_text_field.dart';
import 'package:music_near_me/app/utlis/context_ext.dart';
import 'package:music_near_me/app/utlis/field_validators.dart';
import 'package:flutter/material.dart';

class PasswordFormField extends StatefulWidget {
  final TextEditingController? controller;
  final String? hintText;
  final String? initialValue;
  final ValueChanged<String>? onChanged;
  final String? Function(String?)? validator;
  final FocusNode? focusNode;
  final TextInputAction? textInputAction;
  final VoidCallback? onEditingComplete;
  final AutovalidateMode? autovalidateMode;
  final Key? formFieldKey;
  final Color? borderColor;
  final Color? iconColor;

  const PasswordFormField({
    super.key,
    this.controller,
    this.hintText,
    this.onChanged,
    this.validator,
    this.focusNode,
    this.textInputAction,
    this.onEditingComplete,
    this.initialValue,
    this.autovalidateMode,
    this.formFieldKey,
    this.borderColor,
    this.iconColor,
  });

  @override
  State<PasswordFormField> createState() => _PasswordFormFieldState();
}

class _PasswordFormFieldState extends State<PasswordFormField> {
  bool _obscureText = true;

  void _toggleVisibility() {
    setState(() {
      _obscureText = !_obscureText;
    });
  }

  @override
  Widget build(BuildContext context) {
    return CustomFormField(
      formFieldKey: widget.formFieldKey,
      initialValue: widget.initialValue,
      controller: widget.controller,
      hintText: widget.hintText,
      autovalidateMode: widget.autovalidateMode,
      obscureText: _obscureText,
      onChanged: widget.onChanged,
      maxLines: 1,
      borderColor: widget.borderColor ?? Colors.transparent,
      validator: FieldValidators.compose([
        widget.validator ?? FieldValidators.none(),
        // FieldValidators.password(),
      ]),
      focusNode: widget.focusNode,
      textInputAction: widget.textInputAction,
      onEditingComplete: widget.onEditingComplete,
      keyboardType: TextInputType.visiblePassword,
      prefixIcon: Icon(
        Icons.lock_outline,
        color: widget.iconColor ?? Theme.of(context).colorScheme.outline,
      ),
      suffixIcon: IconButton(
        icon: Icon(
          _obscureText ? Icons.visibility_off : Icons.visibility,
          color: widget.iconColor ?? context.color.outline,
        ),
        onPressed: _toggleVisibility,
      ),
    );
  }
}
