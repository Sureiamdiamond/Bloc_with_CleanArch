
import 'package:clean_arc_with_bloc/core/constants.dart';
import 'package:clean_arc_with_bloc/features/feature_get_comments/data/model/get_comments_model.dart';
import 'package:dio/dio.dart';
import 'package:retrofit/dio.dart';
import 'package:retrofit/error_logger.dart';
import 'package:retrofit/http.dart';
part 'getComments_api_service.g.dart';

@RestApi(baseUrl: base_url)
abstract class GetCommentsApiService {
  factory GetCommentsApiService (Dio dio) = _GetCommentsApiService;
  @GET("/albums")
  Future<HttpResponse<List<GetCommentsModel>>> getComment();
}