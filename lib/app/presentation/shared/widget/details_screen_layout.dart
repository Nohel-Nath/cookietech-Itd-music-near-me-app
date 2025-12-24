  
import 'package:music_near_me/app/utlis/context_ext.dart';
  

  
import 'package:flutter/material.dart';

class DetailsScreenLayout extends StatelessWidget {
  final Widget header;
  final Widget basicInfo;
  final Widget tabBar;
  final List<Widget> tabViews;
  final Widget? bottomSection;
  final TabController? tabController;

  const DetailsScreenLayout({
    super.key,
    required this.header,
    required this.basicInfo,
    required this.tabBar,
    required this.tabViews,
    this.bottomSection,
    this.tabController,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: NestedScrollView(
            headerSliverBuilder: (
                BuildContext context,
                bool innerBoxIsScrolled,
                ) {
              return <Widget>[
                SliverToBoxAdapter(
                  child: Column(
                    children: [
                      header,
                      basicInfo,
                      tabBar,
                      Container(height: 1, color: context.color.surfaceDim),
                    ],
                  ),
                ),
              ];
            },
            body: TabBarView(
              controller: tabController,
              children: tabViews,
            ),
          ),
        ),
        if (bottomSection != null) bottomSection!,
      ],
    );
  }
}
