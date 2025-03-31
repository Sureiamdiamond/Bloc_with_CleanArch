import 'dart:io';

import 'package:clean_arc_with_bloc/features/feature_get_post/data/datasource/remote/get_post_api_service.dart';
import 'package:clean_arc_with_bloc/features/feature_get_post/domain/entity/entities.dart';
import 'package:clean_arc_with_bloc/features/feature_get_post/domain/repository/repo.dart';
import 'package:dio/dio.dart';


class PostRepoImpl implements PostRepo{

  final PostsApiService apiService;
  PostRepoImpl({required this.apiService});

  @override
  Future<List<PostEntities>> getPost() async {
    final httpResponse = await apiService.getPosts();
    if (httpResponse.response.statusCode == HttpStatus.ok) {
      return httpResponse.data;

    } else {
      throw DioException(
          requestOptions: httpResponse.response.requestOptions ,
        error: httpResponse.response.statusMessage
      );
    }
  }}