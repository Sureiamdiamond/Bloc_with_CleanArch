import 'package:clean_arc_with_bloc/features/feature_get_todo/domain/entities/todo_entity.dart';

class TodoModel extends TodoEntity{
  TodoModel({
    required String title,
    required bool complete
  }):super(title: title , completed: complete);


  factory TodoModel.fromJson(Map<String,dynamic>json)=> TodoModel(

      title: json['title'],
    complete: json['completed']
      );


  Map<String , dynamic> toJson()=> {
    "title" : title,
    "completed" : completed
  };



}