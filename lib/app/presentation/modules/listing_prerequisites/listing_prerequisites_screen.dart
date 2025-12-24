
import 'package:music_near_me/app/core/base/screen_state.dart';
import 'package:music_near_me/app/presentation/modules/listing_prerequisites/view_model/listing_prerequisites_view_model.dart';
import 'package:music_near_me/app/presentation/shared/widget/action_card.dart';
import 'package:music_near_me/app/presentation/shared/widget/draggable_bottom_sheet.dart';
import 'package:music_near_me/app/presentation/styles/dimens.dart';
import 'package:music_near_me/app/utlis/context_ext.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ListingPrerequisitesScreen extends StatefulWidget {
  const ListingPrerequisitesScreen({super.key});

  @override
  State<ListingPrerequisitesScreen> createState() => _ListingPrerequisitesScreenState();
}

class _ListingPrerequisitesScreenState extends ScreenState<ListingPrerequisitesScreen> {
  late final viewModel = factoryViewModel(() => ListingPrerequisitesViewModel());

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      maintainBottomViewPadding: true,
      child: DraggableBottomSheet(
        maxChildSize: 0.4,
        initialChildSize: 0.4,
        builder: (context, scrollController) {
          return Padding(
            padding: EdgeInsets.symmetric(horizontal: dimen_20.w, vertical: dimen_20.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              mainAxisSize: MainAxisSize.min,
              children: [
                _buildTitle(context),
                SizedBox(height: dimen_12.h),
                ActionCard(
                  title: 'Verify your phone number',
                  subtitle: 'You have to verify your phone number to continue',
                  onTap: () {
                    // TODO: Navigate to phone verification
                    Navigator.pop(context);
                  },
                ),
                SizedBox(height: dimen_16.h),
                ActionCard(
                  title: 'Add Payout method',
                  subtitle: 'You have to add payout method to continue',
                  onTap: () {
                    // TODO: Navigate to payout method
                    Navigator.pop(context);
                  },
                ),
                // SizedBox(height: dimen_24.h),
                // _buildDismissHandle(context),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildTitle(BuildContext context) {
    return Text(
      'Action needed',
      style: context.textTheme.titleMedium?.copyWith(fontSize: dimen_18.sp),
      textAlign: TextAlign.center,
    );
  }


}
