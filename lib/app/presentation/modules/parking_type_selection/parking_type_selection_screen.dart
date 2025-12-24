import 'package:music_near_me/app/core/base/screen_state.dart';
import 'package:music_near_me/app/domain/model/parking_type.dart';
import 'package:music_near_me/app/presentation/shared/widget/action_card.dart';
import 'package:music_near_me/app/presentation/shared/widget/draggable_bottom_sheet.dart';
import 'package:music_near_me/app/presentation/styles/dimens.dart';
import 'package:music_near_me/app/utlis/context_ext.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ParkingTypeSelectionScreen extends StatefulWidget {
  final void Function(ParkingType)? onParkingTypeSelected;

  const ParkingTypeSelectionScreen({this.onParkingTypeSelected, super.key});

  @override
  State<ParkingTypeSelectionScreen> createState() =>
      _ParkingTypeSelectionScreenState();
}

class _ParkingTypeSelectionScreenState
    extends ScreenState<ParkingTypeSelectionScreen> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      maintainBottomViewPadding: true,
      child: DraggableBottomSheet(
        maxChildSize: 0.85,
        initialChildSize: 0.6,
        builder: (context, scrollController) {
          return SingleChildScrollView(
            controller: scrollController,
            padding: EdgeInsets.symmetric(
              horizontal: dimen_20.w,
              vertical: dimen_20.h,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              mainAxisSize: MainAxisSize.max,
              children: [
                _buildTitle(context),
                SizedBox(height: dimen_12.h),
                ...ParkingType.values.map(
                  (parkingType) => _buildParkingTypeCard(context, parkingType),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildTitle(BuildContext context) {
    return Text(
      'What would you like to host?',
      style: context.textTheme.headlineSmall?.copyWith(
        fontWeight: FontWeight.bold,
        color: Colors.black87,
      ),
      textAlign: TextAlign.center,
    );
  }

  Widget _buildParkingTypeCard(BuildContext context, ParkingType parkingType) {
    return Padding(
      padding: EdgeInsets.only(bottom: dimen_16.h),
      child: ActionCard(
        title: parkingType.name,
        subtitle: parkingType.description,
        onTap: () {
          widget.onParkingTypeSelected?.call(parkingType);
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Selected: ${parkingType.name}'),
              duration: const Duration(seconds: 1),
            ),
          );
        },
        backgroundColor: Colors.grey.shade50,
        iconColor: context.color.primary,
      ),
    );
  }
}
