
import 'package:music_near_me/app/presentation/shared/widget/bordered_avatar.dart';
import 'package:music_near_me/app/utlis/context_ext.dart';
  

  
import 'package:flutter/cupertino.dart';

class UserInfoSmall extends StatelessWidget{

  final String name;
  final String title;
  final String imageUrl;

  const UserInfoSmall({super.key, required this.name,required this.title,required this.imageUrl});



  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        BorderedAvatar(imageUrl: imageUrl),
        const SizedBox(width: 10),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              name,
              style: context.textTheme.labelLarge,
            ),
            Text(
              title,
              style: context.textTheme.labelSmall?.copyWith(fontSize: 12),
            ),
          ],
        )
      ],
    );
  }

}