import 'package:clean_arc_with_bloc/features/feature_get_post/data/datasource/remote/get_post_api_service.dart';
import 'package:clean_arc_with_bloc/features/feature_get_post/data/repository/repo_impl.dart';
import 'package:clean_arc_with_bloc/features/feature_get_post/domain/repository/repo.dart';
import 'package:clean_arc_with_bloc/features/feature_get_post/domain/usecase/get_post_usecase.dart';
import 'package:clean_arc_with_bloc/features/feature_get_post/presentation/bloc/remote_posts_bloc.dart';
import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';

final di = GetIt.instance;

Future<void> initilizeDependencies() async {
  di.registerSingleton<Dio>(Dio());
  di.registerSingleton<PostsApiService>(PostsApiService(di()));
  di.registerSingleton<PostRepo>(
      PostRepoImpl(apiService: di()));
  di.registerSingleton<GetPostUseCase>(GetPostUseCase(postRepo: di()));
  di.registerFactory(() => RemotePostsBloc(getPostsUseCase: di()));
}
