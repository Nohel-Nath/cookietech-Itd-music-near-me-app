  
import 'package:music_near_me/app/core/base/screen_state.dart';
import 'package:music_near_me/app/core/state_management/builders/state_builder.dart';
import 'package:music_near_me/app/domain/model/auth_state.dart';
import 'package:music_near_me/app/domain/model/gender.dart';
import 'package:music_near_me/app/presentation/modules/complete_profile/view_model/complete_profile_view_model.dart';
import 'package:music_near_me/app/presentation/shared/widget/custom_app_bar.dart';
import 'package:music_near_me/app/presentation/shared/widget/drop_down_text_field.dart';
import 'package:music_near_me/app/presentation/shared/widget/loader_wrapper.dart';
import 'package:music_near_me/app/presentation/shared/widget/primary_button.dart';
import 'package:music_near_me/app/presentation/shared/widget/profile_image.dart';
import 'package:music_near_me/app/presentation/styles/colors.dart';
import 'package:music_near_me/app/presentation/styles/dimens.dart';
import 'package:music_near_me/app/routes/app_routes.dart';
import 'package:music_near_me/app/utlis/auth_state_route_extension.dart';
import 'package:music_near_me/app/utlis/context_ext.dart';
import 'package:music_near_me/app/utlis/field_validators.dart';
import 'package:music_near_me/app/utlis/log.dart';
import 'package:flutter/material.dart';
import 'package:music_near_me/app/presentation/shared/widget/custom_text_field.dart';
import 'package:music_near_me/app/presentation/shared/widget/country_code_phone_field.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';


class CompleteProfileScreen extends StatefulWidget {
  const CompleteProfileScreen({super.key});

  @override
  State<CompleteProfileScreen> createState() => _CompleteProfileScreenState();
}

class _CompleteProfileScreenState extends ScreenState<CompleteProfileScreen> {
  // ViewModel instance
  late final CompleteProfileViewModel viewModel = factoryViewModel(
    () => CompleteProfileViewModel(),
  );
  final ImagePicker _picker = ImagePicker();
  XFile? _selectedImage;

  // Form keys
  final _formKey = GlobalKey<FormState>();
  final _phoneFieldKey = GlobalKey<FormFieldState<String>>();

  final TextEditingController _nameController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _initializeProfile();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      appBar: CustomAppBar(
        // title: context.localized.completeProfile,
        centerTitle: true,
        backgroundColor: context.color.surface,
        onBack: () async {
          final response = await viewModel.logoutCommand.execute();
          response?.when(
            onSuccess: (value) {
              context.goNamed(AppRoutes.login.name);
            },
          );
        },
      ),
      body: MultiStateBuilder(
        states: [viewModel.logoutCommand, viewModel.initializeCommand],
        builder: (_, _, _) {
          return LoaderWrapper(
            isLoading:
                viewModel.logoutCommand.isLoading ||
                viewModel.initializeCommand.isLoading,
            child: SafeArea(
              child: LayoutBuilder(
                builder: (context, constraints) {
                  return SingleChildScrollView(
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: dimen_20.w,
                        vertical: dimen_20.h,
                      ),
                      child: ConstrainedBox(
                        constraints: BoxConstraints(
                          minHeight: constraints.maxHeight - dimen_40,
                        ),
                        child: IntrinsicHeight(
                          child: Form(
                            key: _formKey,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                Text(
                                  context.localized.completeProfile,
                                  style: context.textTheme.headlineLarge,
                                  textAlign: TextAlign.center,
                                ),
                                SizedBox(height: dimen_8.h),
                                Text(
                                  context.localized.completeProfileDesc,
                                  style: context.textTheme.bodyLarge?.copyWith(
                                    color: darkGrey,
                                  ),
                                  textAlign: TextAlign.center,
                                ),
                                SizedBox(height: dimen_24.h),
                                _buildProfileImage(),
                                SizedBox(height: dimen_24.h),
                                _buildPersonalInfoFields(),
                                const Spacer(),
                                SizedBox(height: dimen_20.h),
                                _buildSubmitButton(),
                                // SizedBox(height: dimen_20.h),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          );
        },
      ),
    );
  }

  Future<void> _initializeProfile() async {
    final response = await viewModel.initializeCommand.execute();
    response?.when(
      onSuccess: (_) {
        // Profile loaded successfully
        _nameController.text = viewModel.name;
      },
      onError: (error, stack) {
        showError(message: error.toString(), onRetry: _initializeProfile);
      },
    );
  }

  Future<void> _pickImage(ImageSource source) async {
    try {
      final XFile? image = await _picker.pickImage(
        source: source,
        imageQuality: 80,
        maxWidth: 800,
        maxHeight: 800,
      );
      if (image != null) {
        setState(() {
          _selectedImage = image;
        });
        // Update the ViewModel with the selected image
        viewModel.onProfileImageChange(File(image.path));
      }
    } catch (e) {
      Log.debug('Error picking image: $e');
    }
  }

  void _showImageSourceDialog() {
    showDialog<void>(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Select image Source'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: const Icon(Icons.camera_alt),
                title: const Text('Camera'),
                onTap: () {
                  Navigator.pop(context);
                  _pickImage(ImageSource.camera);
                },
              ),
              ListTile(
                leading: const Icon(Icons.photo_library),
                title: const Text('Gallery'),
                onTap: () {
                  Navigator.pop(context);
                  _pickImage(ImageSource.gallery);
                },
              ),
            ],
          ),
        );
      },
    );
  }

  // Gender dropdown items
  List<DropdownMenuItem<Gender>> get _genderItems =>
      Gender.values.map((gender) {
        return DropdownMenuItem(
          value: gender,
          child: Text(
            _getGenderText(gender),
            style: context.textTheme.bodyMedium?.copyWith(
              fontSize: 16.sp,
              color: context.color.tertiary,
            ),
          ),
        );
      }).toList();

  String _getGenderText(Gender gender) {
    switch (gender) {
      case Gender.male:
        return context.localized.male;
      case Gender.female:
        return context.localized.female;
      case Gender.other:
        return context.localized.other;
    }
  }

  // Form field validation functions
  String? _validateRequiredField(String? value) {
    return FieldValidators.compose([
      FieldValidators.required(),
      FieldValidators.minLength(2),
    ])(value);
  }

  Widget _buildProfileImage() {
    return GestureDetector(
      onTap: _showImageSourceDialog,
      child: ProfileImage(
        onEdit: _showImageSourceDialog,
        size: 120,
        image:
            _selectedImage != null
                ? FileImage(File(_selectedImage!.path))
                : null,
      ),
    );
  }

  Widget _buildPersonalInfoFields() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Name Field
        Text('Name', style: context.textTheme.bodySmall),
        SizedBox(height: dimen_8.h),
        CustomFormField(
          controller: _nameController,
          onChanged: (value) {
            viewModel.onNameChange(value);
          },
          prefixIcon: Icon(
            Icons.account_circle_outlined,
            color: context.color.primary,
          ),
          hintText: 'Ex. John Doe',
          keyboardType: TextInputType.name,
          validator: _validateRequiredField,
          hintStyle: context.textTheme.bodySmall?.copyWith(color: darkGrey),
        ),
        SizedBox(height: dimen_16.h),

        // Phone Number Field
        Text('Phone Number', style: context.textTheme.bodySmall),
        SizedBox(height: dimen_8.h),
        CountryCodePhoneField(
          formFieldKey: _phoneFieldKey,
          initialValue: viewModel.phoneNumber,
          initialCountryCode: viewModel.countryCode,
          hintText: 'Enter Phone Number',
          hintStyle: context.textTheme.bodySmall?.copyWith(color: darkGrey),
          onChanged: (value) {
            viewModel.onPhoneChange(value);
          },
          onCountryCodeChanged: (value) {
            viewModel.onCountryCodeChange(value);
          },
          onPhoneNumberChanged: (value) {
            viewModel.onPhoneNumberChange(value);
          },
          // validator: _validatePhoneField,
        ),
        SizedBox(height: dimen_16.h),

        // Gender Field
        Text('Gender', style: context.textTheme.bodySmall),
        SizedBox(height: dimen_8.h),
        DropDownTextField<Gender>(
          prefixIcon: Icon(
            Icons.wc, 
            color: context.color.primary,
            size: 20.sp,
          ),
          hintText: 'Select Gender',
          hintStyle: context.textTheme.bodySmall?.copyWith(
            color: context.color.tertiary.withValues(alpha: 0.6),
          ),
          value: viewModel.gender,
          items: _genderItems,
          onChanged: (value) {
            viewModel.onGenderChange(value);
          },
          validator: (value) => value == null ? 'Please select a gender' : null,
        ),
      ],
    );
  }

  Widget _buildSubmitButton() {
    return MultiStateBuilder(
      states: [viewModel.profileCompleteCommand, viewModel.authState],
      builder: (_, _, _) {
        final enabled =
            !viewModel.profileCompleteCommand.isLoading &&
            !viewModel.authState.isLoading;
        return PrimaryLoadingButton(
          enabled: enabled,
          isLoading: viewModel.profileCompleteCommand.isLoading,
          child: Text(
            'Submit',
            style: context.textTheme.labelLarge?.copyWith(
              color: Colors.white,
              fontSize: dimen_16.sp,
            ),
          ),
          onPressed: () async {
            if (_formKey.currentState?.validate() == true) {
              // Handle form submission with image
              final res = await viewModel.profileCompleteCommand.execute(
                onError: onError,
              );

              res?.when(
                onSuccess: (_) {
                  _validateAuthState();
                },
              );
            }
          },
        );
      },
    );
  }

  void _validateAuthState() {
    viewModel.authState.executeOnce(
      onSuccess: (AuthState authState) {
        final routeName = authState.routeName;

        if (routeName != null) {
          context.goNamed(routeName,extra: authState.extra);
          return;
        }
      },
    );
  }
}
