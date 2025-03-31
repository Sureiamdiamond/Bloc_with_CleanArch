import 'package:bloc/bloc.dart';
import 'package:clean_arc_with_bloc/features/feature_get_comments/domain/entity/get_comments_entity.dart';
import 'package:clean_arc_with_bloc/features/feature_get_comments/domain/usecase/get_comments_usecase.dart';
import 'package:dio/dio.dart';
import 'package:equatable/equatable.dart';
import 'package:meta/meta.dart';

part 'get_comment_event.dart';
part 'get_comment_state.dart';

class GetCommentBloc extends Bloc<GetCommentEvent, GetCommentState> {
  final GetCommentsUseCase getCommentsUseCase;
  GetCommentBloc({required this.getCommentsUseCase}) : super(GetCommentInitial()) {
    on<OnGetCommentEvent>((event, emit)async {
      emit(GetCommentLoading());
      final dataset = await getCommentsUseCase.call();
      if(dataset.isNotEmpty){
        emit(GetCommentSuccess(dataset));
      }
      else{
        emit(GetCommentFailed());
      }
    });
  }
}
