
import 'package:music_near_me/app/core/base/screen_state.dart';
import 'package:music_near_me/app/core/state_management/builders/state_builder.dart';
import 'package:music_near_me/app/domain/model/vehicle.dart';
import 'package:music_near_me/app/domain/model/vehicle_type.dart';
import 'package:music_near_me/app/presentation/modules/add_vehicle/view_model/add_vehicle_view_model.dart';
import 'package:music_near_me/app/presentation/shared/widget/custom_app_bar.dart';
import 'package:music_near_me/app/presentation/shared/widget/custom_text_field.dart';
import 'package:music_near_me/app/presentation/shared/widget/drop_down_text_field.dart';
import 'package:music_near_me/app/presentation/shared/widget/primary_button.dart';
import 'package:music_near_me/app/presentation/styles/assets.dart';
import 'package:music_near_me/app/presentation/styles/dimens.dart';
import 'package:music_near_me/app/utlis/context_ext.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_colorpicker/flutter_colorpicker.dart';
import 'package:go_router/go_router.dart';

class AddVehicleScreen extends StatefulWidget {
  final Vehicle? vehicle; // null for add, non-null for edit

  const AddVehicleScreen({super.key, this.vehicle});

  @override
  State<AddVehicleScreen> createState() => _AddVehicleScreenState();
}

class _AddVehicleScreenState extends ScreenState<AddVehicleScreen> {
  late final AddVehicleViewModel viewModel = factoryViewModel(
    () => AddVehicleViewModel(editingVehicle: widget.vehicle),
  );

  final TextEditingController _brandController = TextEditingController();
  final TextEditingController _modelController = TextEditingController();
  final TextEditingController _licensePlateController = TextEditingController();
  final TextEditingController _yearController = TextEditingController();
  final TextEditingController _colorController = TextEditingController();

  // Form keys for validation
  final _formKey = GlobalKey<FormState>();
  final _brandKey = GlobalKey<FormFieldState<String>>();
  final _modelKey = GlobalKey<FormFieldState<String>>();
  final _licensePlateKey = GlobalKey<FormFieldState<String>>();
  final _yearKey = GlobalKey<FormFieldState<String>>();
  final _vehicleTypeKey = GlobalKey<FormFieldState<VehicleType>>();

  @override
  void initState() {
    super.initState();
    _initialize();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Ensure form fields are initialized after view model is ready
    _updateFormFields();
  }

  void _updateFormFields() {
    if (widget.vehicle != null) {
      _brandController.text = viewModel.brand;
      _modelController.text = viewModel.model;
      _licensePlateController.text = viewModel.licensePlate;
      _yearController.text = viewModel.year;
      _colorController.text = viewModel.colorState.value;
    }
  }

  @override
  void dispose() {
    _brandController.dispose();
    _modelController.dispose();
    _licensePlateController.dispose();
    _yearController.dispose();
    _colorController.dispose();
    super.dispose();
  }

  void _initialize() async {
    // Load vehicle types
    await viewModel.loadVehicleTypes();
  }

  void _onAddVehicle() {
    // Validate all form fields
    if (_formKey.currentState?.validate() == true) {
      viewModel.addVehicleCommand.execute(
        onSuccess: (vehicle) {
          hideLoading();
          
          // Show success message
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                widget.vehicle != null 
                  ? 'Vehicle updated successfully!' 
                  : 'Vehicle added successfully!'
              ),
              backgroundColor: Colors.green,
            ),
          );
          
          // Pop back with success result
          if (mounted) {
            context.pop(true);
          }
        },
        onError: (error) {
          hideLoading();
          onError(error);
        },
        onLoading: (isLoading) {
          if (isLoading) {
            showLoading(lottieAsset: AppAssets.jsonParkSightLoader);
          } else {
            hideLoading();
          }
        },
      );
    } else {
      // Show error message
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please fill all required fields correctly'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: CustomAppBar(
        backgroundColor: Colors.white,
        title: widget.vehicle != null ? 'Edit Vehicle' : 'Add Vehicle',
        centerTitle: true,
      ),
      resizeToAvoidBottomInset: false,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.only(
            left: dimen_20.w,
            right: dimen_20.w,
            top: dimen_8.h,
            bottom: MediaQuery.of(context).viewInsets.bottom + dimen_32.h,
          ),
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                        SizedBox(height: dimen_24.h),
                        Text(
                          'Brand',
                          style: context.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w600,
                            color: Colors.black,
                            fontSize: 16.sp,
                          ),
                        ),
                        SizedBox(height: 12.h),
                        CustomFormField(
                          formFieldKey: _brandKey,
                          controller: _brandController,
                          autovalidateMode: AutovalidateMode.onUserInteraction,
                          hintText: 'Ex. Toyota',
                          keyboardType: TextInputType.text,
                          textInputAction: TextInputAction.next,
                          onChanged: viewModel.setBrand,
                          validator: (value) {
                            if (value == null || value.trim().isEmpty) {
                              return 'Brand is required';
                            }
                            return null;
                          },
                        ),

                        SizedBox(height: 12.h),

                        // Model Section
                        Text(
                          'Model',
                          style: context.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w600,
                            color: Colors.black,
                            fontSize: 16.sp,
                          ),
                        ),
                        SizedBox(height: 12.h),
                        CustomFormField(
                          formFieldKey: _modelKey,
                          controller: _modelController,
                          autovalidateMode: AutovalidateMode.onUserInteraction,
                          hintText: 'Ex. Fortuner',
                          keyboardType: TextInputType.text,
                          textInputAction: TextInputAction.next,
                          onChanged: viewModel.setModel,
                          validator: (value) {
                            if (value == null || value.trim().isEmpty) {
                              return 'Model is required';
                            }
                            return null;
                          },
                        ),

                        SizedBox(height: dimen_12.h),

                        // Car Number Plate Section
                        Text(
                          'Car Number Plate',
                          style: context.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w600,
                            color: Colors.black,
                            fontSize: 16.sp,
                          ),
                        ),
                        SizedBox(height: dimen_12.h),
                        CustomFormField(
                          formFieldKey: _licensePlateKey,
                          controller: _licensePlateController,
                          autovalidateMode: AutovalidateMode.onUserInteraction,
                          hintText: 'Ex. GR 789-IJKL',
                          keyboardType: TextInputType.text,
                          textInputAction: TextInputAction.done,
                          onChanged: viewModel.setLicensePlate,
                          validator: (value) {
                            if (value == null || value.trim().isEmpty) {
                              return 'License plate is required';
                            }
                            return null;
                          },
                        ),
                        SizedBox(height: dimen_12.h),
                        Text(
                          'Vehicle Type',
                          style: context.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w600,
                            color: Colors.black,
                            fontSize: 16.sp,
                          ),
                        ),
                        SizedBox(height: dimen_12.h),

                        StateBuilder(
                          state: viewModel.vehicleTypesCommand,
                          builder: (context, state, _) {
                            return DropDownTextField<VehicleType>(
                              key: _vehicleTypeKey,
                              hintText: 'Vehicle Type',
                              value: viewModel.selectedVehicleType,
                              items: _vehicleType,
                              onChanged: viewModel.selectVehicleType,
                              validator:
                                  (value) =>
                                      value == null
                                          ? 'Please select a vehicle type'
                                          : null,
                            );
                          },
                        ),

                        SizedBox(height: dimen_12.h),

                        // Color Section
                        Text(
                          'Color',
                          style: context.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w600,
                            color: Colors.black,
                            fontSize: 16.sp,
                          ),
                        ),
                        SizedBox(height: dimen_12.h),

                        // Color Field with Color Picker
                        StateBuilder(
                          state: viewModel.colorState,
                          builder: (context, color, _) {
                            return Row(
                              children: [
                                Expanded(
                                  child: CustomFormField(
                                    hintText: 'Select Color',
                                    controller: _colorController,
                                    keyboardType: TextInputType.text,
                                    textInputAction: TextInputAction.done,
                                    readOnly: true,
                                    autovalidateMode:
                                        AutovalidateMode.onUserInteraction,
                                    onChanged: (value) {
                                      // This is read-only, so no need to handle changes
                                    },
                                    validator: (value) {
                                      if (value == null ||
                                          value.trim().isEmpty) {
                                        return 'Color is required';
                                      }
                                      return null;
                                    },
                                  ),
                                ),
                                SizedBox(width: 16.w),
                                GestureDetector(
                                  onTap: () => _showColorSelectionDialog(context),
                                  child: Container(
                                    width: 56.w,
                                    height: 56.h,
                                    decoration: BoxDecoration(
                                      color: _getColorFromHex(
                                        color.isEmpty ? '#FF0000' : color,
                                      ),
                                      shape: BoxShape.circle,
                                      border: Border.all(
                                        color: context.color.tertiary,
                                        width: 2.5,
                                      ),
                                      boxShadow: [
                                        BoxShadow(
                                          color: _getColorFromHex(
                                            color.isEmpty ? '#FF0000' : color,
                                          ).withValues(alpha: 0.3),
                                          blurRadius: 8,
                                          offset: const Offset(0, 2),
                                        ),
                                      ],
                                    ),
                                    child: Center(
                                    child: Icon(
                                        Icons.palette,
                                      color: Colors.white,
                                        size: 20.sp,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            );
                          },
                        ),

                        SizedBox(height: dimen_12.h),

                        // Year Section
                        Text(
                          'Year',
                          style: context.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w600,
                            color: Colors.black,
                            fontSize: 16.sp,
                          ),
                        ),
                        SizedBox(height: dimen_12.h),
                        CustomFormField(
                          formFieldKey: _yearKey,
                          controller: _yearController,
                          autovalidateMode: AutovalidateMode.onUserInteraction,
                          hintText: 'Ex. 2020',
                          keyboardType: TextInputType.number,
                          textInputAction: TextInputAction.done,
                          onChanged: viewModel.setYear,
                          validator: (value) {
                            if (value == null || value.trim().isEmpty) {
                              return 'Year is required';
                            }
                            final year = int.tryParse(value);
                            if (year == null ||
                                year < 1900 ||
                                year > DateTime.now().year + 1) {
                              return 'Please enter a valid year between 1900 and ${DateTime.now().year + 1}';
                            }
                            return null;
                          },
                        ),

                        SizedBox(height: dimen_24.h),
                        Row(
                          children: [
                            Expanded(
                              child: PrimaryButton(
                                text: widget.vehicle != null ? 'Update Vehicle' : 'Add Vehicle',
                                onPressed: _onAddVehicle,
                                padding: EdgeInsets.symmetric(vertical: 16.h),
                                borderRadius: 100,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: dimen_12.h),
              ],
            ),
          ),
        ),
      ),
    );
  }

  List<DropdownMenuItem<VehicleType>> get _vehicleType =>
      viewModel.vehicleTypesCommand.value?.map((type) {
        return DropdownMenuItem(value: type, child: Text(type.name));
      }).toList() ??
      [];


  // Predefined color options
  final List<String> _predefinedColors = [
    '#FF0000', // Red
    '#00FF00', // Green
    '#0000FF', // Blue
    '#FFFF00', // Yellow
    '#FF00FF', // Magenta
    '#00FFFF', // Cyan
    '#FFA500', // Orange
    '#800080', // Purple
    '#FFC0CB', // Pink
    '#A52A2A', // Brown
    '#808080', // Gray
    '#000000', // Black
    '#FFFFFF', // White
    '#FF69B4', // Hot Pink
    '#32CD32', // Lime Green
    '#FFD700', // Gold
  ];

  void _showColorSelectionDialog(BuildContext context) {
    showDialog<void>(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(
            'Select Color',
            style: context.textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.w700,
              color: context.color.onSurface,
            ),
          ),
          content: SizedBox(
            width: double.maxFinite,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Predefined colors grid
                GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 4,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                  ),
                  itemCount: _predefinedColors.length,
                  itemBuilder: (context, index) {
                    final colorHex = _predefinedColors[index];
                    final color = _getColorFromHex(colorHex);
                    final isSelected = viewModel.colorState.value == colorHex;
                    
                    return GestureDetector(
                      onTap: () {
                        viewModel.setColor(colorHex);
                        _colorController.text = colorHex;
                        Navigator.of(context).pop();
                      },
                      child: Container(
                        decoration: BoxDecoration(
                          color: color,
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: isSelected 
                                ? context.color.primary 
                                : context.color.tertiary.withValues(alpha: 0.3),
                            width: isSelected ? 3 : 2,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: color.withValues(alpha: 0.3),
                              blurRadius: 6,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        child: isSelected
                            ? Center(
                                child: Icon(
                                  Icons.check,
                                  color: _getContrastColor(color),
                                  size: 20.sp,
                                ),
                              )
                            : null,
                      ),
                    );
                  },
                ),
                SizedBox(height: 20.h),
                // Custom color option
                GestureDetector(
                  onTap: () {
                    Navigator.of(context).pop();
                    _showCustomColorPicker(context);
                  },
                  child: Container(
                    width: double.infinity,
                    padding: EdgeInsets.symmetric(vertical: 16.h, horizontal: 20.w),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          Colors.red,
                          Colors.orange,
                          Colors.yellow,
                          Colors.green,
                          Colors.blue,
                          Colors.indigo,
                          Colors.purple,
                        ],
                        begin: Alignment.centerLeft,
                        end: Alignment.centerRight,
                      ),
                      borderRadius: BorderRadius.circular(12.r),
                      border: Border.all(
                        color: context.color.tertiary.withValues(alpha: 0.3),
                        width: 1.5,
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.tune,
                          color: Colors.white,
                          size: 20.sp,
                        ),
                        SizedBox(width: 8.w),
                        Text(
                          'Custom Color',
                          style: context.textTheme.bodyLarge?.copyWith(
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text(
                'Cancel',
                style: TextStyle(
                  color: context.color.primary,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  void _showCustomColorPicker(BuildContext context) {
    showDialog<void>(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(
            'Custom Color Picker',
            style: context.textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.w700,
              color: context.color.onSurface,
            ),
          ),
          content: SingleChildScrollView(
            child: ColorPicker(
              pickerColor: _getColorFromHex(
                viewModel.colorState.value.isEmpty
                    ? '#FF0000'
                    : viewModel.colorState.value,
              ),
              onColorChanged: (Color color) {
                final hexColor = color.toHexString(
                  includeHashSign: true,
                  toUpperCase: true,
                  enableAlpha: true,
                );
                final hashedHexColor = '#$hexColor';
                viewModel.setColor(hashedHexColor);
                _colorController.text = hashedHexColor;
              },
              pickerAreaHeightPercent: 0.8,
            ),
          ),
          actions: <Widget>[
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text(
                'Cancel',
                style: TextStyle(
                  color: context.color.onSurfaceVariant,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text(
                'Select',
                style: TextStyle(
                  color: context.color.primary,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  // Helper method to get contrasting color for text/icons
  Color _getContrastColor(Color color) {
    // Calculate luminance
    final luminance = (0.299 * color.red + 0.587 * color.green + 0.114 * color.blue) / 255;
    return luminance > 0.5 ? Colors.black : Colors.white;
  }

  Color _getColorFromHex(String hexColor) {
    try {
      if (hexColor.startsWith('#')) {
        return Color(int.parse(hexColor.substring(1), radix: 16) + 0xFF000000);
      }
      return Colors.grey;
    } catch (e) {
      return Colors.grey;
    }
  }
}
