part of 'get_todo_bloc.dart';

@immutable
sealed class GetTodoState {
  final List<TodoEntity>? todo;
  final DioException? error;
  GetTodoState({this.todo , this.error});
}

final class GetTodoInitial extends GetTodoState {}

final class GetTodoSuccess extends GetTodoState {
  GetTodoSuccess(List<TodoEntity> todo):super(todo: todo);
}

final class GetTodoFailed extends GetTodoState {}

final class GetTodoLoading extends GetTodoState {}
