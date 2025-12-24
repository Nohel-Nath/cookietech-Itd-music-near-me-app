import 'package:music_near_me/app/data/datasource/remote/model/response/switch_role_response.dart';
import 'package:music_near_me/app/domain/model/profile.dart';

extension SwitchRoleResponseMapper on SwitchRoleResponse{

  UserRole toUserRole(){
    if(role == 'host'){
      return UserRole.host;
    }else{
      return UserRole.driver;
    }
  }
}