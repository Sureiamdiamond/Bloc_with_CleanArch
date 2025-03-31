import 'package:clean_arc_with_bloc/features/feature_get_comments/domain/entity/get_comments_entity.dart';

abstract class GetCommentsRepo {
  Future<List<GetCommentsEntities>> getComments();
}