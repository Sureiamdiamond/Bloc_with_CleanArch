import 'package:bloc/bloc.dart';
import 'package:clean_arc_with_bloc/features/feature_get_post/domain/entity/entities.dart';
import 'package:clean_arc_with_bloc/features/feature_get_post/domain/usecase/get_post_usecase.dart';
import 'package:dio/dio.dart';
import 'package:equatable/equatable.dart';
import 'package:meta/meta.dart';

part 'remote_posts_event.dart';
part 'remote_posts_state.dart';

class RemotePostsBloc extends Bloc<RemotePostsEvent, RemotePostsState> {
  final GetPostUseCase getPostsUseCase;
  RemotePostsBloc({required this.getPostsUseCase})
      : super(RemotePostsInitial()) {
    on<OnGetPostsEvent>((event, emit) async {
      emit(RemotePostsLoading());
      final dataset = await getPostsUseCase.call();
      if (dataset.isNotEmpty) {
        // emit(RemotePostsLoading());
        emit(RemotePostsSuccess(dataset));
      } else {
        emit(RemotePostsFailed());
      }
    });
  }
}
