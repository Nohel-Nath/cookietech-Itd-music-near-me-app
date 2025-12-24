
import 'package:music_near_me/app/core/base/screen_state.dart';
import 'package:music_near_me/app/core/services/permission_manager.dart';
import 'package:music_near_me/app/core/state_management/builders/state_builder.dart';
import 'package:music_near_me/app/presentation/modules/location_search/view_model/location_search_view_model.dart';
import 'package:music_near_me/app/presentation/modules/location_search/widget/location_search_item.dart';
import 'package:music_near_me/app/presentation/modules/location_search/widget/search_current_location_button.dart';
import 'package:music_near_me/app/presentation/shared/widget/draggable_bottom_sheet.dart';
import 'package:music_near_me/app/presentation/shared/widget/search_text_field.dart';
import 'package:music_near_me/app/presentation/styles/colors.dart';
import 'package:music_near_me/app/presentation/styles/dimens.dart';
import 'package:music_near_me/app/utlis/context_ext.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class LocationSearchScreen extends StatefulWidget {
  final void Function(String placeId)? onPlaceSelected;
  final void Function()? onUseCurrentLocation;

  const LocationSearchScreen({
    this.onPlaceSelected,
    this.onUseCurrentLocation,
    super.key,
  });

  @override
  State<LocationSearchScreen> createState() => _LocationSearchScreenState();
}

class _LocationSearchScreenState extends ScreenState<LocationSearchScreen> {
  late final LocationSearchViewModel viewModel;
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    viewModel = LocationSearchViewModel();
  }

  @override
  void dispose() {
    _searchController.dispose();
    viewModel.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      maintainBottomViewPadding: true,
      child: DraggableBottomSheet(
        maxChildSize: 0.9,
        minChildSize: 0.9,
        initialChildSize: 0.9,
        builder: (context, scrollController) {
          return LayoutBuilder(
            builder: (context, constraints) {
              return SingleChildScrollView(
                controller: scrollController,
                padding: EdgeInsets.symmetric(
                  horizontal: dimen_20.w,
                  vertical: dimen_20.h,
                ),
                child: ConstrainedBox(
                  constraints: BoxConstraints(
                    minHeight: constraints.maxHeight - 40.h,
                  ),
                  // Account for padding
                  child: IntrinsicHeight(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        SearchTextField(
                          controller: _searchController,
                          hintText: 'Search location...',
                          onChanged: viewModel.onSearchQueryChanged,
                        ),
                        SizedBox(height: dimen_16.h),

                        // Use my current location option
                        SearchCurrentLocationButton(
                          onTap: () async {
                            final hasLocationPermission =
                                await PermissionManager.instance
                                    .requestLocationPermission(
                                      context: context,
                                    );
                            if (hasLocationPermission) {
                              widget.onUseCurrentLocation?.call();
                              context.pop();
                            }
                          },
                        ),

                        Divider(height: dimen_24.h, color: Colors.grey[300]),

                        // Search Results Section
                        Text(
                          'SEARCH RESULT',
                          style: context.textTheme.bodyMedium?.copyWith(
                            color: darkGrey,
                          ),
                        ),
                        SizedBox(height: dimen_12.h),

                        // Search results - using Column instead of ListView to avoid IntrinsicHeight conflict
                        StateBuilder(
                          state: viewModel.searchPlaceCommand,
                          builder: (context, _, _) {
                            return Column(
                              children: [
                                for (
                                  int index = 0;
                                  index < viewModel.searchResults.length;
                                  index++
                                ) ...[
                                  LocationSearchItem(
                                    place: viewModel.searchResults[index],
                                    onTap: () {
                                      widget.onPlaceSelected?.call(
                                        viewModel.searchResults[index].placeId,
                                      );
                                      context.pop();
                                    },
                                  ),
                                  if (index <
                                      viewModel.searchResults.length - 1)
                                    SizedBox(height: dimen_8.h),
                                ],
                              ],
                            );
                          },
                        ),

                        // // Search results list with separated builder
                        // Expanded(
                        //   child: _SearchResultsBuilder(viewModel: viewModel),
                        // ),
                      ],
                    ),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
