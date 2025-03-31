
import 'package:clean_arc_with_bloc/core/constants.dart';
import 'package:clean_arc_with_bloc/features/feature_get_post/data/model/posts.dart';
import 'package:dio/dio.dart';
import 'package:retrofit/dio.dart';
import 'package:retrofit/error_logger.dart';
import 'package:retrofit/http.dart';
part 'get_post_api_service.g.dart';


@RestApi(baseUrl: base_url)
abstract class PostsApiService {
  factory PostsApiService(Dio dio) = _PostsApiService;

  @GET('/posts')
  Future<HttpResponse<List<PostModel>>> getPosts();
}
