import 'package:clean_arc_with_bloc/features/feature_get_comments/domain/entity/get_comments_entity.dart';
import 'package:clean_arc_with_bloc/features/feature_get_post/domain/entity/entities.dart';

class GetCommentsModel extends GetCommentsEntities {
  GetCommentsModel({
    required int userid,
    required int id,
    required String title,
  }) : super(userId: userid, id: id, title: title);


  // To JSON method
  Map<String, dynamic> toJson() {
    return {
      'userId': userId,
      'id': id,
      'title': title,
    };
  }

  // From JSON method
  factory GetCommentsModel.fromJson(Map<String, dynamic> json) {
    return GetCommentsModel(
      userid: json['userId'] ,
      id: json['id'] ,
      title: json['title'] ,
    );
  }
}
