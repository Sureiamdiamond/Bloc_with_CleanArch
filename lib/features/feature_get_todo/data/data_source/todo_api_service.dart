
import 'package:clean_arc_with_bloc/core/constants.dart';
import 'package:clean_arc_with_bloc/features/feature_get_todo/data/model/todo_model.dart';
import 'package:dio/dio.dart';
import 'package:retrofit/dio.dart';
import 'package:retrofit/error_logger.dart';
import 'package:retrofit/http.dart';
part 'todo_api_service.g.dart';

@RestApi(baseUrl: base_url)
abstract class TodoApiService {
  factory TodoApiService (Dio dio) = _TodoApiService;
  
  @GET('/todos')
  Future<HttpResponse<List<TodoModel>>> getTodo();
}