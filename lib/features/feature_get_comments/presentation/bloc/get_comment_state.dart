part of 'get_comment_bloc.dart';

@immutable
sealed class GetCommentState extends Equatable {
  final List<GetCommentsEntities>? comments;
  final DioException? error;
  GetCommentState({ this.comments,  this.error});

  @override
  // TODO: implement props
  List<Object?> get props => [comments , error];
}

final class GetCommentInitial extends GetCommentState {

}

final class GetCommentLoading extends GetCommentState {

}

final class GetCommentSuccess extends GetCommentState {
  GetCommentSuccess(List<GetCommentsEntities>comments):super(comments: comments);
}

final class GetCommentFailed extends GetCommentState {

}
