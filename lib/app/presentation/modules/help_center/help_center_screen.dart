
import 'package:music_near_me/app/core/base/screen_state.dart';
import 'package:music_near_me/app/core/state_management/builders/state_builder.dart';
import 'package:music_near_me/app/domain/model/faq.dart';
import 'package:music_near_me/app/presentation/modules/help_center/view_model/help_center_vew_model.dart';
import 'package:music_near_me/app/presentation/modules/help_center/widget/faq_tab.dart';
import 'package:music_near_me/app/presentation/modules/help_center/widget/contact_us_tab.dart';
import 'package:music_near_me/app/presentation/shared/widget/custom_app_bar.dart';
import 'package:music_near_me/app/presentation/shared/widget/loader.dart';
import 'package:music_near_me/app/presentation/shared/widget/cupertino_tab_bar.dart';
import 'package:music_near_me/app/presentation/styles/dimens.dart';
import 'package:music_near_me/app/utlis/context_ext.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class HelpCenterScreen extends StatefulWidget {
  const HelpCenterScreen({super.key});

  @override
  State<HelpCenterScreen> createState() => _HelpCenterScreenState();
}

class _HelpCenterScreenState extends ScreenState<HelpCenterScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  late final HelpCenterVewModel viewModel = factoryViewModel(
    () => HelpCenterVewModel(),
  );

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    viewModel.loadFaqs();
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.color.surface,
      appBar: CustomAppBar(
        title: 'Help Center',
        centerTitle: true,
        backgroundColor: context.color.surface,
        elevation: 0,
        onBack: () => Navigator.of(context).pop(),
      ),
      body: Column(
        children: [
          // Cupertino Tab Bar
          CupertinoTabBar(
            controller: _tabController,
            tabs: const ['FAQ', 'Contact Us'],
          ),

          // Content based on selected tab
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                StateBuilder(
                  state: viewModel.fetchFaqCommand,
                  builder: (context, HelpCenterFaqData? faqData, _) {
                    if (faqData == null) {
                      return const Center(
                        child: Loader(size: dimen_56),
                      );
                    }
                    return FaqTab(
                      faqData: faqData,
                      onCardDecoration: _buildCardDecoration,
                    );
                  },
                ),
                const ContactUsTab(),
              ],
            ),
          ),
        ],
      ),
    );
  }


  BoxDecoration _buildCardDecoration() {
    return BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(12.r),
      border: Border.all(
        color: context.color.primary.withValues(alpha: 0.2),
        width: 1.5,
      ),
      boxShadow: [
        BoxShadow(
          color: context.color.primary.withValues(alpha: 0.08),
          blurRadius: 8,
          offset: const Offset(0, 2),
        ),
        BoxShadow(
          color: context.color.primary.withValues(alpha: 0.04),
          blurRadius: 16,
          offset: const Offset(0, 4),
        ),
      ],
    );
  }

}
