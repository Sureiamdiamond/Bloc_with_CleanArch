part of 'get_comment_bloc.dart';

@immutable
sealed class GetCommentEvent extends Equatable {
  const GetCommentEvent();
  @override
  // TODO: implement props
  List<Object?> get props => [];
}
 class OnGetCommentEvent extends GetCommentEvent{}