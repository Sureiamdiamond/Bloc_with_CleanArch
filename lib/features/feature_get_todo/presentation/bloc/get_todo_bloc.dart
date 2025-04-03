import 'package:bloc/bloc.dart';
import 'package:clean_arc_with_bloc/features/feature_get_todo/domain/entities/todo_entity.dart';
import 'package:clean_arc_with_bloc/features/feature_get_todo/domain/usecase/todo_usecase.dart';
import 'package:dio/dio.dart';
import 'package:equatable/equatable.dart';
import 'package:meta/meta.dart';

part 'get_todo_event.dart';
part 'get_todo_state.dart';

class GetTodoBloc extends Bloc<GetTodoEvent, GetTodoState> {
  final TodoUsecase todoUsecase;
  GetTodoBloc({required this.todoUsecase})
      : super(GetTodoInitial()) {
    on<GetTodoEvent>((event, emit) async {
      emit(GetTodoLoading());
      final dataset = await todoUsecase.call();
      if (dataset.isNotEmpty){
        emit(GetTodoSuccess(dataset));
        }else{
        emit(GetTodoFailed());
      }
    });
  }
}
