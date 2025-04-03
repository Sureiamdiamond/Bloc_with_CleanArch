part of 'get_todo_bloc.dart';

@immutable
sealed class GetTodoEvent extends  Equatable{
  const GetTodoEvent();

  @override
  List<Object?> get props => [];
}
class OnGetTodoEvent extends GetTodoEvent{}
