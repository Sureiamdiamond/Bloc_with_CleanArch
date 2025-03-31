import 'package:clean_arc_with_bloc/features/feature_get_post/domain/entity/entities.dart';

abstract class PostRepo {
  Future<List<PostEntities>> getPost();
}