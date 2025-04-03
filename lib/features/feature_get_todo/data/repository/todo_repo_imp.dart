import 'dart:io';
import 'package:clean_arc_with_bloc/features/feature_get_todo/data/data_source/todo_api_service.dart';
import 'package:clean_arc_with_bloc/features/feature_get_todo/domain/entities/todo_entity.dart';
import 'package:clean_arc_with_bloc/features/feature_get_todo/domain/repository/todo_repo.dart';
import 'package:dio/dio.dart';

class TodoRepoImp implements TodoRepo{
  final TodoApiService todoApiService;
  TodoRepoImp({required this.todoApiService});

  @override
  Future<List<TodoEntity>> getTodo() async {
    final httpResponse =  await todoApiService.getTodo();
    if (httpResponse.response.statusCode == HttpStatus.ok) {
      return httpResponse.data;

    } else {
      throw DioException(
          requestOptions: httpResponse.response.requestOptions ,
          error: httpResponse.response.statusMessage
      );
    }
  }
}