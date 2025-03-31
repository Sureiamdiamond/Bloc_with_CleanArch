import 'package:equatable/equatable.dart';

class PostEntities extends Equatable {
  final int userid, id;
  final String title, body;

  const PostEntities({ required this.body, required this.title, required this.id, required this.userid});

  @override
  List<Object?> get props => [userid, body, title, id];
}