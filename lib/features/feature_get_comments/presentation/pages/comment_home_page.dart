import 'package:clean_arc_with_bloc/features/feature_get_comments/presentation/bloc/get_comment_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CommentHomePage extends StatelessWidget {
  const CommentHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocBuilder<GetCommentBloc, GetCommentState>(
        builder: (context, state) {
          if (state is GetCommentLoading) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }
          if (state is GetCommentFailed) {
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
          if (state is GetCommentSuccess) {
            return Padding(
              padding: const EdgeInsets.all(8.0),
              child: SizedBox(
                  height: MediaQuery.sizeOf(context).height,
                  width: MediaQuery.sizeOf(context).width,
                  child: ListView.builder(
                    itemCount: state.comments!.length,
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
                              Text(state.comments![index].userId.toString()),
                              SizedBox(height: 5,),
                              Text(state.comments![index].id.toString()),
                              SizedBox(height: 5,),
                              Text(state.comments![index].title.toString() , style: TextStyle(fontWeight: FontWeight.bold),),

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
