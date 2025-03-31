
import 'package:clean_arc_with_bloc/features/feature_get_post/domain/entity/entities.dart';

class PostModel extends PostEntities{
  const PostModel({
    required int userId,
    required int id,
    required String title,
    required String body,
  }) :super(userid: userId , body: body , title: title , id: id);


  factory PostModel.fromJson(Map<String,dynamic>json)=> PostModel(
          body: json['body'],
          title: json['title'],
          id: json['id'],
          userId: json['userId']);

  Map<String , dynamic> toJson()=> {
        "userId": userid ,
        "body" : body,
        "title" : title,
        "id" : id
      };


}


