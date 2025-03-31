import 'package:clean_arc_with_bloc/core/constants.dart';
import 'package:clean_arc_with_bloc/features/feature_get_user/data/model/get_user_model.dart';
import 'package:dio/dio.dart';
import 'package:retrofit/dio.dart';
import 'package:retrofit/error_logger.dart';
import 'package:retrofit/http.dart';
part 'get_user_api_service.g.dart';

@RestApi(baseUrl: base_url)
abstract class GetUserApiService {

  factory GetUserApiService(Dio dio) = _GetUserApiService;

  @GET('/users')
  Future<HttpResponse<List<GetUserModel>>> getUser();
}