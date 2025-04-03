import 'package:clean_arc_with_bloc/features/feature_get_post/presentation/bloc/remote_posts_bloc.dart';
import 'package:clean_arc_with_bloc/features/feature_get_todo/presentation/bloc/get_todo_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class TodoHomePage extends StatelessWidget {
  const TodoHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocBuilder<GetTodoBloc, GetTodoState>(
        builder: (context, state) {
          if (state is GetTodoLoading) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }
          if (state is GetTodoFailed) {
            return const Center(
              child: Column(
                children: [
                  Text(
                    "Erorr",
                    style: TextStyle(
                      color: Colors.red,
                      fontWeight: FontWeight.bold,
                      fontSize: 30,
                    ),
                  ),
                  Text(
                    "Please check your Internet connection!",
                    style: TextStyle(
                      color: Colors.red,
                      fontWeight: FontWeight.bold,
                      fontSize: 15,
                    ),
                  ),
                ],
              ),
            );
          }
          if (state is GetTodoSuccess) {
            return Padding(
              padding: const EdgeInsets.all(8.0),
              child: SizedBox(
                  height: MediaQuery.sizeOf(context).height,
                  width: MediaQuery.sizeOf(context).width,
                  child: ListView.builder(
                    itemCount: state.todo!.length,
                    itemBuilder: (context, index) {
                      return Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Container(
                          decoration: BoxDecoration(
                            color: Colors.amber[100],
                            borderRadius: BorderRadius.circular(13.0),
                          ),
                          child: Column(
                            children: [

                              Text(state.todo![index].title.toString() , style: TextStyle(fontWeight: FontWeight.bold , fontSize: 16),),
                              SizedBox(height: 7,),

                              Text(
                                state.todo![index].completed.toString(),
                                style: TextStyle(
                                  color: state.todo![index].completed
                                      ? Colors.green
                                      : Colors.red,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  )),
            );
          }
          return const Center(child: CircularProgressIndicator());
        },
      ),
    );
  }
}
