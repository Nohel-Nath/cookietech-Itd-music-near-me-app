import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:music_near_me/app/presentation/styles/dimens.dart';
import 'package:music_near_me/app/utlis/context_ext.dart';
import 'package:music_near_me/app/presentation/shared/widget/controllers/phone_validation_controller.dart';




const double _kBorderRadius = 8.0;

class CountryCodePhoneField extends StatefulWidget {
  final String? hintText;
  final String? initialValue;
  final String? initialCountryCode;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onCountryCodeChanged;
  final ValueChanged<String>? onPhoneNumberChanged;
  final String? Function(String?)? validator;
  final TextEditingController? controller;
  final FocusNode? focusNode;
  final TextInputAction? textInputAction;
  final VoidCallback? onEditingComplete;
  final TextStyle? hintStyle;
  final GlobalKey<FormFieldState<String>>? formFieldKey; // Added for external validation control

  const CountryCodePhoneField({
    super.key,
    this.hintText,
    this.initialValue,
    this.initialCountryCode,
    this.onChanged,
    this.onCountryCodeChanged,
    this.onPhoneNumberChanged,
    this.validator,
    this.controller,
    this.focusNode,
    this.textInputAction,
    this.onEditingComplete,
    this.hintStyle,
    this.formFieldKey, // Added to constructor
  });

  @override
  State<CountryCodePhoneField> createState() => _CountryCodePhoneFieldState();
}

class _CountryCodePhoneFieldState extends State<CountryCodePhoneField> {
  late TextEditingController _controller;
  late FocusNode _focusNode;
  late final GlobalKey<FormFieldState<String>> _formFieldKey;
  late final PhoneValidationController _validationController;

  // Common country codes
  final List<Map<String, String>> _countryCodes = [
    {'code': '+1', 'country': 'US', 'name': 'United States', 'flag': '🇺🇸'},
    {'code': '+1', 'country': 'CA', 'name': 'Canada', 'flag': '🇨🇦'},
    {'code': '+44', 'country': 'GB', 'name': 'United Kingdom', 'flag': '🇬🇧'},
    {'code': '+33', 'country': 'FR', 'name': 'France', 'flag': '🇫🇷'},
    {'code': '+49', 'country': 'DE', 'name': 'Germany', 'flag': '🇩🇪'},
    {'code': '+39', 'country': 'IT', 'name': 'Italy', 'flag': '🇮🇹'},
    {'code': '+34', 'country': 'ES', 'name': 'Spain', 'flag': '🇪🇸'},
    {'code': '+31', 'country': 'NL', 'name': 'Netherlands', 'flag': '🇳🇱'},
    {'code': '+32', 'country': 'BE', 'name': 'Belgium', 'flag': '🇧🇪'},
    {'code': '+41', 'country': 'CH', 'name': 'Switzerland', 'flag': '🇨🇭'},
    {'code': '+43', 'country': 'AT', 'name': 'Austria', 'flag': '🇦🇹'},
    {'code': '+45', 'country': 'DK', 'name': 'Denmark', 'flag': '🇩🇰'},
    {'code': '+46', 'country': 'SE', 'name': 'Sweden', 'flag': '🇸🇪'},
    {'code': '+47', 'country': 'NO', 'name': 'Norway', 'flag': '🇳🇴'},
    {'code': '+358', 'country': 'FI', 'name': 'Finland', 'flag': '🇫🇮'},
    {'code': '+7', 'country': 'RU', 'name': 'Russia', 'flag': '🇷🇺'},
    {'code': '+86', 'country': 'CN', 'name': 'China', 'flag': '🇨🇳'},
    {'code': '+81', 'country': 'JP', 'name': 'Japan', 'flag': '🇯🇵'},
    {'code': '+82', 'country': 'KR', 'name': 'South Korea', 'flag': '🇰🇷'},
    {'code': '+91', 'country': 'IN', 'name': 'India', 'flag': '🇮🇳'},
    {'code': '+880', 'country': 'BD', 'name': 'Bangladesh', 'flag': '🇧🇩'},
    {'code': '+61', 'country': 'AU', 'name': 'Australia', 'flag': '🇦🇺'},
    {'code': '+64', 'country': 'NZ', 'name': 'New Zealand', 'flag': '🇳🇿'},
    {'code': '+55', 'country': 'BR', 'name': 'Brazil', 'flag': '🇧🇷'},
    {'code': '+52', 'country': 'MX', 'name': 'Mexico', 'flag': '🇲🇽'},
    {'code': '+54', 'country': 'AR', 'name': 'Argentina', 'flag': '🇦🇷'},
    {'code': '+56', 'country': 'CL', 'name': 'Chile', 'flag': '🇨🇱'},
    {'code': '+57', 'country': 'CO', 'name': 'Colombia', 'flag': '🇨🇴'},
    {'code': '+51', 'country': 'PE', 'name': 'Peru', 'flag': '🇵🇪'},
    {'code': '+58', 'country': 'VE', 'name': 'Venezuela', 'flag': '🇻🇪'},
    {'code': '+27', 'country': 'ZA', 'name': 'South Africa', 'flag': '🇿🇦'},
    {'code': '+20', 'country': 'EG', 'name': 'Egypt', 'flag': '🇪🇬'},
    {'code': '+234', 'country': 'NG', 'name': 'Nigeria', 'flag': '🇳🇬'},
    {'code': '+254', 'country': 'KE', 'name': 'Kenya', 'flag': '🇰🇪'},
    {'code': '+966', 'country': 'SA', 'name': 'Saudi Arabia', 'flag': '🇸🇦'},
    {'code': '+971', 'country': 'AE', 'name': 'United Arab Emirates', 'flag': '🇦🇪'},
    {'code': '+974', 'country': 'QA', 'name': 'Qatar', 'flag': '🇶🇦'},
    {'code': '+965', 'country': 'KW', 'name': 'Kuwait', 'flag': '🇰🇼'},
    {'code': '+973', 'country': 'BH', 'name': 'Bahrain', 'flag': '🇧🇭'},
    {'code': '+968', 'country': 'OM', 'name': 'Oman', 'flag': '🇴🇲'},
    {'code': '+962', 'country': 'JO', 'name': 'Jordan', 'flag': '🇯🇴'},
    {'code': '+961', 'country': 'LB', 'name': 'Lebanon', 'flag': '🇱🇧'},
    {'code': '+963', 'country': 'SY', 'name': 'Syria', 'flag': '🇸🇾'},
    {'code': '+964', 'country': 'IQ', 'name': 'Iraq', 'flag': '🇮🇶'},
    {'code': '+98', 'country': 'IR', 'name': 'Iran', 'flag': '🇮🇷'},
    {'code': '+90', 'country': 'TR', 'name': 'Turkey', 'flag': '🇹🇷'},
    {'code': '+972', 'country': 'IL', 'name': 'Israel', 'flag': '🇮🇱'},
    {'code': '+970', 'country': 'PS', 'name': 'Palestine', 'flag': '🇵🇸'},
  ];

  @override
  void initState() {
    super.initState();
    _controller = widget.controller ?? TextEditingController();
    _focusNode = widget.focusNode ?? FocusNode();
    _formFieldKey = widget.formFieldKey ?? GlobalKey<FormFieldState<String>>();
    _validationController = PhoneValidationController();
    
    // Initialize controller with initial values
    final initialCountryCode = widget.initialCountryCode ?? '+1';
    final initialPhoneNumber = widget.initialValue ?? '';
    
    _validationController.updateCountryCode(initialCountryCode);
    _validationController.updatePhoneNumber(initialPhoneNumber);
    
    // Set initial value if provided
    if (widget.initialValue != null) {
      _controller.text = widget.initialValue!;
    }

  }

  @override
  void dispose() {
    if (widget.controller == null) {
      _controller.dispose();
    }
    if (widget.focusNode == null) {
      _focusNode.dispose();
    }
    super.dispose();
  }

  void _onCountryCodeChanged(String countryCode) {
    _validationController.updateCountryCode(countryCode);
    widget.onCountryCodeChanged?.call(countryCode);
    _notifyPhoneChange();
  }

  void _onPhoneNumberChanged(String phoneNumber) {
    _validationController.updatePhoneNumber(phoneNumber);
    widget.onPhoneNumberChanged?.call(phoneNumber);
    _notifyPhoneChange();
  }


  void _notifyPhoneChange() {
    // Notify parent with full phone number including country code
    final fullPhoneNumber = _validationController.fullPhoneNumber;
    widget.onChanged?.call(fullPhoneNumber);
    // Update the FormField value for validation
    _formFieldKey.currentState?.didChange(fullPhoneNumber);
  }


  String? _validatePhoneField(String? value) {
    // First use custom validator if provided
    if (widget.validator != null) {
      return widget.validator!(value);
    }
    
    // Ensure controller is up to date with current text field value
    final currentText = _controller.text;
    _validationController.updatePhoneNumber(currentText);
    
    // Built-in validation logic using current controller state
    return _validationController.validatePhoneNumber();
  }

  @override
  Widget build(BuildContext context) {
    return FormField<String>(
      key: _formFieldKey,
      validator: _validatePhoneField,
      builder: (FormFieldState<String> field) {
        final hasError = field.hasError;
        final isFocused = _focusNode.hasFocus;
        
        // Determine border color based on state
        Color borderColor;
        if (hasError) {
          borderColor = context.color.error;
        } else if (isFocused) {
          borderColor = context.color.primary;
        } else {
          borderColor = context.color.primary.withValues(alpha: 0.3);
        }

        return Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(_kBorderRadius.r),
            boxShadow: [
              BoxShadow(
                color: (Color.lerp(context.color.primary, Colors.white, 0.3) ?? context.color.primary).withValues(alpha: 0.1),
                blurRadius: 4,
                offset: const Offset(0, 1),
              ),
            ],
          ),
          child: InputDecorator(
            decoration: InputDecoration(
              hintText: widget.hintText,
              hintStyle: widget.hintStyle ?? context.textTheme.bodyLarge?.copyWith(
                fontSize: 16.sp,
                color: context.color.tertiary.withValues(alpha: 0.6),
              ),
              filled: true,
              fillColor: Colors.white,
              errorText: field.errorText,
              errorStyle: context.textTheme.bodyMedium?.copyWith(
                fontSize: 14.sp,
                color: context.color.error,
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(_kBorderRadius.r),
                borderSide: BorderSide(
                  color: borderColor,
                  width: 1.5,
                ),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(_kBorderRadius.r),
                borderSide: BorderSide(
                  color: borderColor,
                  width: 1.5,
                ),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(_kBorderRadius.r),
                borderSide: BorderSide(
                  color: borderColor,
                  width: 2.0,
                ),
              ),
              errorBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(_kBorderRadius.r),
                borderSide: BorderSide(
                  color: context.color.error,
                  width: 1.5,
                ),
              ),
              focusedErrorBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(_kBorderRadius.r),
                borderSide: BorderSide(
                  color: context.color.error,
                  width: 2.0,
                ),
              ),
              contentPadding: EdgeInsets.symmetric(
                vertical: dimen_12.h,
                horizontal: dimen_12.w,
              ),
            ),
            child: Row(
              children: [
                // Country code picker with flag
                GestureDetector(
                  onTap: _showCountryCodePicker,
                  child: Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: dimen_4.w,
                      vertical: dimen_2.h,
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        // Flag display
                        Text(
                          _getCurrentFlag(),
                          style: TextStyle(fontSize: 18.sp),
                        ),
                        SizedBox(width: dimen_6.w),
                        // Country code
                        Text(
                          _validationController.selectedCountryCode,
                          style: context.textTheme.bodyMedium?.copyWith(
                            fontSize: 16.sp,
                            fontWeight: FontWeight.w500,
                            color: context.color.tertiary,
                          ),
                        ),
                        SizedBox(width: dimen_2.w),
                        Icon(
                          Icons.keyboard_arrow_down_rounded,
                          color: context.color.tertiary.withValues(alpha: 0.6),
                          size: 14.sp,
                        ),
                      ],
                    ),
                  ),
                ),
                // Vertical separator
                Container(
                  height: 20.h,
                  width: 1.w,
                  color: context.color.tertiary.withValues(alpha: 0.3),
                  margin: EdgeInsets.symmetric(horizontal: dimen_8.w),
                ),
                // Phone number input
                Expanded(
                  child: TextField(
                    controller: _controller,
                    focusNode: _focusNode,
                    keyboardType: TextInputType.phone,
                    textInputAction: widget.textInputAction,
                    onEditingComplete: widget.onEditingComplete,
                    onChanged: _onPhoneNumberChanged,
                    style: context.textTheme.bodyMedium?.copyWith(
                      fontSize: 16.sp,
                      color: context.color.tertiary,
                    ),
                    decoration: InputDecoration(
                      hintText: _validationController.phoneNumber.isEmpty 
                          ? (widget.hintText ?? _validationController.getHintText())
                          : null,
                      hintStyle: widget.hintStyle ?? context.textTheme.bodyLarge?.copyWith(
                        fontSize: 16.sp,
                        color: context.color.tertiary.withValues(alpha: 0.6),
                      ),
                      border: InputBorder.none,
                      contentPadding: EdgeInsets.zero,
                      isDense: true,
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  String _getCurrentFlag() {
    final currentCode = _validationController.selectedCountryCode;
    final country = _countryCodes.firstWhere(
      (country) => country['code'] == currentCode,
      orElse: () => _countryCodes.first,
    );
    return country['flag']!;
  }

  void _showCountryCodePicker() {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        height: MediaQuery.of(context).size.height * 0.6,
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(20),
          ),
        ),
        child: Column(
          children: [
            // Handle bar
            Container(
              margin: EdgeInsets.only(top: dimen_8.h),
              width: 40.w,
              height: 4.h,
              decoration: BoxDecoration(
                color: Colors.grey.shade300,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            // Header
            Padding(
              padding: EdgeInsets.all(dimen_16.w),
              child: Row(
                children: [
                  Text(
                    'Select Country',
                    style: context.textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const Spacer(),
                  IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.close),
                  ),
                ],
              ),
            ),
            // Country list
            Expanded(
              child: ListView.builder(
                itemCount: _countryCodes.length,
                itemBuilder: (context, index) {
                  final country = _countryCodes[index];
                  final isSelected = country['code'] == _validationController.selectedCountryCode;
                  
                  return ListTile(
                    leading: Text(
                      country['flag']!,
                      style: TextStyle(fontSize: 24.sp),
                    ),
                    title: Text(
                      country['name']!,
                      style: context.textTheme.bodyLarge?.copyWith(
                        fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                      ),
                    ),
                    subtitle: Text(
                      '${country['country']!} ${country['code']!}',
                      style: context.textTheme.bodySmall?.copyWith(
                        color: Colors.grey.shade600,
                      ),
                    ),
                    onTap: () {
                      _onCountryCodeChanged(country['code']!);
                      Navigator.pop(context);
                    },
                    tileColor: isSelected ? context.color.primary.withValues(alpha: 0.1) : null,
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
