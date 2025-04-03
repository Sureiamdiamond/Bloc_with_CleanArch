import 'package:clean_arc_with_bloc/core/usecase/usecase.dart';
import 'package:clean_arc_with_bloc/features/feature_get_todo/domain/entities/todo_entity.dart';
import 'package:clean_arc_with_bloc/features/feature_get_todo/domain/repository/todo_repo.dart';

class TodoUsecase implements UseCase<List<TodoEntity>, void>{

  final TodoRepo todoRepo;
  const TodoUsecase({required this.todoRepo});

  @override
  Future<List<TodoEntity>> call({void params}) {
    return todoRepo.getTodo();

  }

}