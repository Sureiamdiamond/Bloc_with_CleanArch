import 'dart:io';

import 'package:clean_arc_with_bloc/features/feature_get_comments/data/data_source/getComments_api_service.dart';
import 'package:clean_arc_with_bloc/features/feature_get_comments/domain/entity/get_comments_entity.dart';
import 'package:clean_arc_with_bloc/features/feature_get_comments/domain/repository/get_comments_repo.dart';
import 'package:dio/dio.dart';

class GetCommentsRepoImpl implements GetCommentsRepo{
  final GetCommentsApiService getCommentsApiService;
  GetCommentsRepoImpl({required this.getCommentsApiService});
  @override
  Future<List<GetCommentsEntities>> getComments() async {
    final httpResponse = await getCommentsApiService.getComment();
    if (httpResponse.response.statusCode == HttpStatus.ok ){
      return httpResponse.data;
    } else{

    }
    throw DioException(requestOptions: httpResponse.response.requestOptions);
  }

}

