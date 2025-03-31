import 'package:equatable/equatable.dart';

class GetCommentsEntities extends Equatable{
  final int userId;
  final int id;
  final String title;
 const GetCommentsEntities({required this.id ,required this.userId , required this.title });
  @override
  // TODO: implement props
  List<Object?> get props => [userId , id , title];

}