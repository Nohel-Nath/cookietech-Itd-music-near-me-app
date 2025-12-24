
import 'package:music_near_me/app/presentation/shared/widget/user_info_small.dart';
import 'package:music_near_me/app/routes/app_routes.dart';
import 'package:music_near_me/app/utlis/context_ext.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class ProviderListItem extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    return Card(
      color: Color(0xFFF4F6F9),
      shadowColor: Colors.transparent,
      child: Padding(
        padding: EdgeInsets.all(14),
        child: Column(
          children: [
            UserInfoSmall(name: 'Dr. Aaron ', title: 'Certified Therapist', imageUrl: 'https://i.pravatar.cc/150?img=47'),
            SizedBox(height: 10,),
            Row(
              children: [
                Expanded(
                    child: OutlinedButton(
                        onPressed: (){},
                        child: Text('View Profile',style: context.textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w600,color: context.color.primary),),
                      style: OutlinedButton.styleFrom(
                        side:  BorderSide(
                          color: context.color.primary,
                          width: 1.0,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10.0),
                        ),
                      ),
                    ),
                ),
                SizedBox(width: 10,),
                Expanded(
                    child: FilledButton(
                        onPressed: (){
                          context.pushNamed(AppRoutes.booking.name);
                        },
                        child: Text('Book Session',style: context.textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w600,color: context.color.onPrimary)),
                      style: FilledButton.styleFrom(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10.0),
                          side:  BorderSide(
                            color: context.color.primary,
                            width: 1.0,
                          ),
                        ),
                      ),
                    )
                )

              ],
            )
          ],
        ),
      ),
    );
  }


}