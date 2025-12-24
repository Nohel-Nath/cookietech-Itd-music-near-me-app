
import 'package:music_near_me/app/domain/model/screening_list.dart';

import '../model/category.dart';
import '../model/option.dart';
import '../model/question.dart';

abstract class PreScreeningRepository{
  Future<ScreeningList> submitPreScreening( Map<Category, Map<Question, Option>> answer);
}