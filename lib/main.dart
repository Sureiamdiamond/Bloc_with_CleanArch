import 'package:clean_arc_with_bloc/features/feature_get_comments/data/data_source/getComments_api_service.dart';
import 'package:clean_arc_with_bloc/features/feature_get_comments/data/repository/get_comment_repo_imp.dart';
import 'package:clean_arc_with_bloc/features/feature_get_comments/domain/usecase/get_comments_usecase.dart';
import 'package:clean_arc_with_bloc/features/feature_get_comments/presentation/bloc/get_comment_bloc.dart';
import 'package:clean_arc_with_bloc/features/feature_get_todo/data/data_source/todo_api_service.dart';
import 'package:clean_arc_with_bloc/features/feature_get_todo/data/repository/todo_repo_imp.dart';
import 'package:clean_arc_with_bloc/features/feature_get_todo/domain/usecase/todo_usecase.dart';
import 'package:clean_arc_with_bloc/features/feature_get_todo/presentation/bloc/get_todo_bloc.dart';
import 'package:clean_arc_with_bloc/features/feature_get_todo/presentation/pages/todo_homepage.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'features/feature_get_comments/presentation/pages/comment_home_page.dart';
import 'injection_container.dart';

void main() async {
  await initilizeDependencies();
  runApp(const MyApp());
}


//-----------------main for todos
class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: BlocProvider<GetTodoBloc>(
        create: (context) =>GetTodoBloc(todoUsecase:
        TodoUsecase(todoRepo: TodoRepoImp(todoApiService: TodoApiService(Dio()))))..add(OnGetTodoEvent()),
        child: TodoHomePage(),
      ),
    );
  }
}



//-----------------main for comments
// class MyApp extends StatelessWidget {
//   const MyApp({super.key});
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'Flutter Demo',
//       theme: ThemeData(
//         colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
//         useMaterial3: true,
//       ),
//       home: BlocProvider<GetCommentBloc>(
//         create: (context) =>GetCommentBloc(getCommentsUseCase:
//         GetCommentsUseCase(getCommentsRepo: GetCommentsRepoImpl(getCommentsApiService: GetCommentsApiService(Dio()))))..add(OnGetCommentEvent()),
//         child: CommentHomePage(),
//       ),
//     );
//   }
// }


//-----------------main for users

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'Flutter Demo',
//       theme: ThemeData(
//         colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
//         useMaterial3: true,
//       ),
//       home: BlocProvider<GetUsersBloc>(
//         create: (context) =>GetUsersBloc(getUserUsecase:
//         GetUserUsecase(getUserRepo: GetUserRepoImpl(getUserApiService: GetUserApiService(Dio()))))..add(OnGetUsersEvent()),
//         child: GetUserHomePage(),
//       ),
//     );
//   }
// }



//-------------------- main for posts

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'Flutter Demo',
//       theme: ThemeData(
//         colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
//         useMaterial3: true,
//       ),
//       home: BlocProvider<RemotePostsBloc>(
//         create: (context) => di()..add(OnGetPostsEvent()),
//         child: HomePage(),
//       ),
//     );
//   }
// }
