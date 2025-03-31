import 'package:clean_arc_with_bloc/features/feature_get_user/presentation/bloc/get_users_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class GetUserHomePage extends StatelessWidget {
  const GetUserHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocBuilder<GetUsersBloc , GetUsersState>(
          builder: (context , state){
            if(state is GetUsersLoading){
              return Center(child: CircularProgressIndicator());
            }
            if(state is GetUsersFailed){
              return Center(
                child: Text("error" , style: TextStyle(color: Colors.red),),
              );
            }
            if(state is GetUsersSuccess){
              return SizedBox(
                child: ListView.builder(
                  itemCount: 10,
                    itemBuilder: (context , index){
                      return Column(
                        children: [
                          SizedBox(height: 20,),
                          Text(state.users![index].id.toString()),
                          Text(state.users![index].name.toString()),
                          Text(state.users![index].username.toString()),
                          Text(state.users![index].email.toString()),
                        ],
                      );
                    }
                ),
              );
            }
            return Center(child: CircularProgressIndicator(),);
          }
      ),
    );
  }
}
