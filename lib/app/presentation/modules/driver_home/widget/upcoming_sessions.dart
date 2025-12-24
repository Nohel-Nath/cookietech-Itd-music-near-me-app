
import 'package:music_near_me/app/presentation/shared/widget/secondary_button.dart';
import 'package:music_near_me/app/presentation/shared/widget/user_info_small.dart';
import 'package:music_near_me/app/presentation/styles/colors.dart';
import 'package:music_near_me/app/utlis/context_ext.dart';
import 'package:flutter/material.dart';
import '../../../styles/assets.dart';

class UpcomingSessionCard extends StatelessWidget {
  const UpcomingSessionCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: const Color(0x1A0096D1),
      margin: null,
      shadowColor: Colors.transparent,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Stack(
        children: [
          Positioned.fill(
            child: Image.asset(
              AppAssets.bgUpcomingSession,
              fit: BoxFit.cover,
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Title
                Text(
                  'Upcoming Session',
                  style: context.textTheme.bodyLarge?.copyWith(color: context.color.primary),
                ),
                const SizedBox(height: 12),
                // Profile Row
                const UserInfoSmall(name: 'Sahana V', title: 'Msc in Clinical Psychology', imageUrl: 'https://i.pravatar.cc/150?img=47'),
                const SizedBox(height: 12),

                // Divider
                const Divider(color: Color(0x1A0096D1), thickness: 1),

                const SizedBox(height: 12),

                // Date and Time Row
                Row(
                  children: [
                    const Icon(Icons.calendar_today, color: primaryTextColor, size: 16),
                    const SizedBox(width: 6),
                    Text(
                      '31st March ’22',
                      style: context.textTheme.labelSmall?.copyWith(fontSize: 12),
                    ),
                    const SizedBox(width: 15),
                    const Icon(Icons.access_time, color: primaryTextColor, size: 16),
                    const SizedBox(width: 6),
                    Text(
                      '7:30 PM - 8:30 PM',
                      style: context.textTheme.labelSmall?.copyWith(fontSize: 12),
                    ),
                  ],
                ),

                const SizedBox(height: 12),

                // Reschedule Button
                SecondaryButton(
                  onPressed: () {},
                  child: const Text(
                    'Reschedule',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}