import 'package:clean_arc_with_bloc/features/feature_get_todo/domain/entities/todo_entity.dart';

abstract class TodoRepo {
  Future<List<TodoEntity>> getTodo();
}