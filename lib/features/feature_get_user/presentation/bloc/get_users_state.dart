part of 'get_users_bloc.dart';

@immutable
sealed class GetUsersState extends Equatable{
  final List<GetUserEntities>? users;
  final DioException? error;
  GetUsersState({this.users , this.error});
  @override
  // TODO: implement props
  List<Object?> get props => [users,error];
}

 class GetUsersInitial extends GetUsersState {}

 class GetUsersSuccess extends GetUsersState {
  GetUsersSuccess(List<GetUserEntities>users):super(users: users);
 }

 class GetUsersFailed extends GetUsersState {}

 class GetUsersLoading extends GetUsersState {}
