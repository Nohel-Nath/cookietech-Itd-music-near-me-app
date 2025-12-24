  
import 'package:music_near_me/app/utlis/context_ext.dart';



import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'outlined_radio_button.dart';
enum YesNoAnswer { YES, NO }
class YesNoQuestion extends StatelessWidget {
  final String question;
  final String? error;
  final YesNoAnswer? answer;
  final void Function(YesNoAnswer) onChanged;

  const YesNoQuestion({super.key, required this.question, this.error, required this.answer, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _questionText(context,question),
        if(error != null)...[
          Text(
            error!,
            style: context.textTheme.titleSmall?.copyWith(
              fontWeight: FontWeight.w600,
              color: context.color.error,
            ),
          ),
        ],
        const SizedBox(height: 20),
        Row(
          children: [
            Expanded(child: OutlinedRadioButton(
              label: 'Yes',
              selected: answer == YesNoAnswer.YES,
              onTap: () {
                onChanged(YesNoAnswer.YES);
              },
            ),),
            const SizedBox(width: 12),
            Expanded(child:  OutlinedRadioButton(
              label: 'No',
              selected: answer == YesNoAnswer.NO,
              onTap: () {
                onChanged(YesNoAnswer.NO);
              },
            ),),

          ],
        ),
      ],
    );
  }


  Widget _questionText(BuildContext context,String question){
    return Text(
      question,
      style: context.textTheme.titleMedium?.copyWith(
        fontWeight: FontWeight.w500,
      ),
    );
  }

  Widget __questionTextShimmer(){
    return  Column(
      children: [
        Container(
          width: double.infinity,
          height: 20.h,
          decoration: BoxDecoration(
            color: Colors.grey,
            borderRadius: BorderRadius.circular(16),
          ),
        ),
        Container(
          width: 150.w,
          height: 20.h,
          decoration: BoxDecoration(
            color: Colors.grey,
            borderRadius: BorderRadius.circular(16),
          ),
        )
      ],
    );
  }

}


class YesNoQuestionShimmer extends StatelessWidget{
  const YesNoQuestionShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: double.infinity,
          height: 20.h,
          decoration: BoxDecoration(
            color: Colors.grey,
            borderRadius: BorderRadius.circular(16),
          ),
        ),
        const SizedBox(height: 5),
        Container(
          width: 150.w,
          height: 20.h,
          decoration: BoxDecoration(
            color: Colors.grey,
            borderRadius: BorderRadius.circular(16),
          ),
        ),
        const SizedBox(height: 20),
        Row(
          children: [
            Expanded(child: Container(
              height: 46.h,
              decoration: BoxDecoration(
                color: Colors.grey,
                borderRadius: BorderRadius.circular(10),
              ),
            ),),
            const SizedBox(width: 12),
            Expanded(child: Container(
              height: 46.h,
              decoration: BoxDecoration(
                color: Colors.grey,
                borderRadius: BorderRadius.circular(10),
              ),
            ),),
          ],
        ),
      ],
    );
  }

}