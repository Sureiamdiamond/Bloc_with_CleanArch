import 'package:equatable/equatable.dart';

class GetUserEntities extends Equatable{

  final int id;
  final String name , username , email;

 const GetUserEntities({required this.id , required this.name , required this.username , required this.email});

  @override
  List<Object?> get props => [
    id , name , username , email
  ];


}