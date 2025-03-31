import 'package:clean_arc_with_bloc/features/feature_get_user/domain/entity/get_user_entitiy.dart';

class GetUserModel extends GetUserEntities{
  GetUserModel({
    required int id_,
    required String name_,
    required String username_,
    required String email_}):super(id: id_ , name: name_ , username: username_ , email: email_);

    factory GetUserModel.fromJson(Map<String,dynamic>json)=> GetUserModel(
      id_: json['id'],
      name_: json['name'],
      username_: json['username'],
      email_: json['email']
    );

    Map<String , dynamic> toJson()=>
        {
          "id_"  : id,
          "name_" : name,
          "username_" : username,
          "email_" : email

        };

}

