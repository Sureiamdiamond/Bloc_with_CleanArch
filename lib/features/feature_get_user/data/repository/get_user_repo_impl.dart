import 'dart:io';

import 'package:clean_arc_with_bloc/features/feature_get_user/data/data_source/get_user_api_service.dart';
import 'package:clean_arc_with_bloc/features/feature_get_user/domain/entity/get_user_entitiy.dart';
import 'package:clean_arc_with_bloc/features/feature_get_user/domain/repository/get_user_repo.dart';
import 'package:dio/dio.dart';
import 'package:retrofit/dio.dart';

class GetUserRepoImpl implements GetUserRepo{
  final GetUserApiService getUserApiService;
  GetUserRepoImpl({required this.getUserApiService});

  @override
  Future<List<GetUserEntities>> getUser() async{
    final httpRes =  await getUserApiService.getUser();
    if(httpRes.response.statusCode == HttpStatus.ok){
      return httpRes.data;
    } else{
    throw DioException(requestOptions: httpRes.response.requestOptions);
  }

}}