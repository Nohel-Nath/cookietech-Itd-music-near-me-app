import 'package:music_near_me/app/core/base/screen_state.dart';
import 'package:music_near_me/app/core/state_management/builders/state_builder.dart';
import 'package:music_near_me/app/presentation/modules/edit_profile/view_model/edit_profile_view_model.dart';
import 'package:music_near_me/app/presentation/shared/widget/custom_app_bar.dart';
import 'package:music_near_me/app/presentation/shared/widget/primary_button.dart';
import 'package:music_near_me/app/presentation/shared/widget/custom_text_field.dart';
import 'package:music_near_me/app/presentation/shared/widget/loader_wrapper.dart';
import 'package:music_near_me/app/presentation/shared/widget/profile_image.dart';
import 'package:music_near_me/app/presentation/styles/colors.dart';
import 'package:music_near_me/app/presentation/styles/dimens.dart';
import 'package:music_near_me/app/utlis/context_ext.dart';
import 'package:music_near_me/app/utlis/file_utils.dart';
import 'package:music_near_me/app/utlis/field_validators.dart';
import 'package:music_near_me/app/utlis/log.dart';
import 'package:music_near_me/app/domain/model/gender.dart';
import 'package:music_near_me/app/domain/model/profile.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';

class EditProfileScreen extends StatefulWidget {
  final Profile? profile;

  const EditProfileScreen({super.key, this.profile});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends ScreenState<EditProfileScreen> {
  late final EditProfileViewModel viewModel = factoryViewModel(
        () => EditProfileViewModel(),
  );

  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final ImagePicker _imagePicker = ImagePicker();
  final _formKey = GlobalKey<FormState>();
  File? _selectedImage;
  Gender? _selectedGender;

  @override
  void initState() {
    super.initState();
    _initializeProfile();
  }

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.color.surface,
      resizeToAvoidBottomInset: true,
      appBar: CustomAppBar(
        title: '',
        centerTitle: true,
        backgroundColor: context.color.surface,
        onBack: () => Navigator.of(context).pop(),
      ),
      body: MultiStateBuilder(
        states: [viewModel.initializeCommand, viewModel.updateProfileCommand],
        builder: (_, _, _) {
          return LoaderWrapper(
            isLoading: viewModel.initializeCommand.isLoading,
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
                                  'Edit Profile',
                                  style: context.textTheme.headlineLarge,
                                  textAlign: TextAlign.center,
                                ),
                                SizedBox(height: dimen_8.h),
                                Text(
                                  'Update your profile information',
                                  style: context.textTheme.bodyLarge?.copyWith(
                                    color: darkGrey,
                                  ),
                                  textAlign: TextAlign.center,
                                ),
                                SizedBox(height: dimen_24.h),
                                _buildProfileImage(),
                                SizedBox(height: dimen_24.h),
                                _buildFormFields(),
                                const Spacer(),
                                SizedBox(height: dimen_20.h),
                                _buildSubmitButton(),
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
        _phoneController.text = viewModel.phoneNumber;
        _selectedGender = viewModel.gender;
      },
      onError: (error, stack) {
        showError(message: error.toString(), onRetry: _initializeProfile);
      },
    );
  }

  Future<void> _pickImage(ImageSource source) async {
    try {
      final XFile? image = await _imagePicker.pickImage(
        source: source,
        imageQuality: 80,
        maxWidth: 800,
        maxHeight: 800,
      );
      if (image != null) {
        setState(() {
          _selectedImage = File(image.path);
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
          title: const Text('Select Image Source'),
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

  void _showGenderBottomSheet() {
    showModalBottomSheet<void>(
      context: context,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
      ),
      builder: (BuildContext context) {
        return Container(
          padding: EdgeInsets.all(20.w),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 40.w,
                height: 4.h,
                decoration: BoxDecoration(
                  color: Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(2.r),
                ),
              ),
              SizedBox(height: 20.h),
              Text(
                'Select Gender',
                style: context.textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(height: 20.h),
              ...Gender.values.map((Gender gender) {
                return ListTile(
                  leading: Icon(
                    Icons.wc,
                    color: _selectedGender == gender
                        ? context.color.primary
                        : context.color.outline,
                  ),
                  title: Text(
                    _getGenderText(gender),
                    style: context.textTheme.bodyLarge?.copyWith(
                      color: _selectedGender == gender
                          ? context.color.primary
                          : context.color.onSurface,
                      fontWeight: _selectedGender == gender
                          ? FontWeight.w600
                          : FontWeight.normal,
                    ),
                  ),
                  trailing: _selectedGender == gender
                      ? Icon(
                    Icons.check,
                    color: context.color.primary,
                  )
                      : null,
                  onTap: () {
                    setState(() {
                      _selectedGender = gender;
                    });
                    viewModel.onGenderChange(gender);
                    Navigator.pop(context);
                  },
                );
              }),
              SizedBox(height: 20.h),
            ],
          ),
        );
      },
    );
  }

  Widget _buildProfileImage() {
    return StateBuilder(
      state: viewModel.profileState,
      builder: (context, profile, _) {
        return GestureDetector(
          onTap: _showImageSourceDialog,
          child: ProfileImage(
            onEdit: _showImageSourceDialog,
            size: 120,
            image: _selectedImage != null
                ? FileImage(_selectedImage!)
                : (profile?.profileImageUrl != null &&
                profile!.profileImageUrl!.isNotEmpty

                ? NetworkImage(
                Fileutlis.getNetworkImagePath(profile.profileImageUrl!))

                : null),
          ),
        );
      },
    );
  }

  Widget _buildFormFields() {
    return StateBuilder(
      state: viewModel.profileState,
      builder: (context, profile, _) {
        if (profile == null) return const SizedBox();

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Name Field (Editable)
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
              hintText: 'Enter your name',
              keyboardType: TextInputType.name,
              validator: FieldValidators.compose([
                FieldValidators.required(),
                FieldValidators.minLength(2),
              ]),
              hintStyle: context.textTheme.bodySmall?.copyWith(color: darkGrey),
            ),
            SizedBox(height: dimen_16.h),

            // Email Field (Non-editable)
            Text('Email', style: context.textTheme.bodySmall),
            SizedBox(height: dimen_8.h),
            CustomFormField(
              initialValue: profile.email,
              readOnly: true,
              prefixIcon: Icon(
                Icons.email_outlined,
                color: context.color.outline,
              ),
              hintText: 'Email address',
              hintStyle: context.textTheme.bodySmall?.copyWith(color: darkGrey),
              fillColor: Colors.grey.shade100,
              borderColor: Colors.grey.shade300,
            ),
            SizedBox(height: dimen_16.h),

            // Phone Number Field (Editable)
            Text('Phone Number', style: context.textTheme.bodySmall),
            SizedBox(height: dimen_8.h),
            CustomFormField(
              controller: _phoneController,
              onChanged: (value) {
                viewModel.onPhoneNumberChange(value);
              },
              prefixIcon: Icon(
                Icons.phone_outlined,
                color: context.color.primary,
              ),
              hintText: 'Enter your phone number',
              keyboardType: TextInputType.phone,
              validator: FieldValidators.compose([
                FieldValidators.required(),
                FieldValidators.phoneNumber(),
              ]),
              hintStyle: context.textTheme.bodySmall?.copyWith(color: darkGrey),
            ),
            SizedBox(height: dimen_16.h),

            // Gender Field (Editable)
            Text('Gender', style: context.textTheme.bodySmall),
            SizedBox(height: dimen_8.h),
            GestureDetector(
              onTap: _showGenderBottomSheet,
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  border: Border.all(
                    color: context.color.primary.withValues(alpha: 0.3),
                    width: 1.5,
                  ),
                  borderRadius: BorderRadius.circular(8.r),
                ),
                child: Padding(
                  padding: EdgeInsets.symmetric(
                      horizontal: 12.w, vertical: 16.h),
                  child: Row(
                    children: [
                      Icon(
                        Icons.wc,
                        color: context.color.primary,
                        size: 20.sp,
                      ),
                      SizedBox(width: 12.w),
                      Expanded(
                        child: Text(
                          _selectedGender != null ? _getGenderText(
                              _selectedGender!) : 'Select your gender',
                          style: _selectedGender != null
                              ? context.textTheme.bodyMedium?.copyWith(
                            fontSize: 16.sp,
                            color: context.color.tertiary,
                          )
                              : context.textTheme.bodyLarge?.copyWith(
                            fontSize: 16.sp,
                            color: context.color.tertiary.withValues(
                                alpha: 0.6),
                          ),
                        ),
                      ),
                      Icon(
                        Icons.keyboard_arrow_down,
                        color: context.color.outline,
                        size: 20.sp,
                      ),
                    ],
                  ),
                ),
              ),
            ),
            // Gender validation error
            if (_selectedGender == null &&
                _formKey.currentState?.validate() == false)
              Padding(
                padding: EdgeInsets.only(top: 4.h),
                child: Text(
                  'Please select your gender',
                  style: context.textTheme.bodyMedium?.copyWith(
                    fontSize: 14.sp,
                    color: Colors.red,
                  ),
                ),
              ),
          ],
        );
      },
    );
  }

  Widget _buildSubmitButton() {
    return StateBuilder(
      state: viewModel.updateProfileCommand,
      builder: (_, _, _) {
        final enabled = !viewModel.updateProfileCommand.isLoading;
        return PrimaryLoadingButton(
          enabled: enabled,
          isLoading: viewModel.updateProfileCommand.isLoading,
          child: Text(
            'Update Profile',
            style: context.textTheme.labelLarge?.copyWith(
              color: Colors.white,
              fontSize: dimen_16.sp,
            ),
          ),
          onPressed: () async {
            // Validate form fields
            bool isFormValid = _formKey.currentState?.validate() == true;

            // Validate gender selection
            if (_selectedGender == null) {
              setState(() {}); // Trigger rebuild to show validation error
              return;
            }

            if (isFormValid) {
              final res = await viewModel.updateProfileCommand.execute(
                onError: onError,
              );

              res?.when(
                onSuccess: (profile) {
                  // Show success message
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: const Text('Profile updated successfully!'),
                      backgroundColor: context.color.primary,
                    ),
                  );
                  // Navigate back
                  Navigator.of(context).pop(profile);
                },
              );
            }
          },
        );
      },
    );
  }

  String _getGenderText(Gender gender) {
    switch (gender) {
      case Gender.male:
        return 'Male';
      case Gender.female:
        return 'Female';
      case Gender.other:
        return 'Other';
    }
  }
}