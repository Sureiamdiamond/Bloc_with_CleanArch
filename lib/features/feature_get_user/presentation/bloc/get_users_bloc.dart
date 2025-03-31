import 'package:bloc/bloc.dart';
import 'package:clean_arc_with_bloc/features/feature_get_user/domain/entity/get_user_entitiy.dart';
import 'package:clean_arc_with_bloc/features/feature_get_user/domain/usecase/get_user_usecase.dart';
import 'package:dio/dio.dart';
import 'package:equatable/equatable.dart';
import 'package:meta/meta.dart';

part 'get_users_event.dart';
part 'get_users_state.dart';

class GetUsersBloc extends Bloc<GetUsersEvent, GetUsersState> {
  final GetUserUsecase getUserUsecase;
  GetUsersBloc({ required this.getUserUsecase})
      : super(GetUsersInitial()) {
    on<GetUsersEvent>((event, emit) async{
       emit(GetUsersLoading());
       final dataset = await getUserUsecase.call();
       if (dataset.isNotEmpty){
         emit(GetUsersSuccess(dataset));
       }else{
         emit(GetUsersInitial());
       }
     }
    );
  }
}
