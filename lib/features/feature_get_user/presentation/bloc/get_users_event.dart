part of 'get_users_bloc.dart';

@immutable
sealed class GetUsersEvent extends Equatable{
  GetUsersEvent();
  @override
  // TODO: implement props
  List<Object?> get props => [];
}

class OnGetUsersEvent extends GetUsersEvent{}