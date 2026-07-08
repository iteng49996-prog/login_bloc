import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:untitled/features/home/bloc/login_cubit.dart';
import 'package:untitled/features/home/bloc/login_state.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  /*void initState()
  {
    BlocProvider.of<LoginCubit>(context).getLogin();
    super.initState();
  }*/
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue.shade300,
        foregroundColor: Colors.white,
        title: Text("Home"),
      ),
      body: Padding(padding: EdgeInsets.symmetric(vertical: 20),
        child: BlocBuilder<LoginCubit,LoginState>(
            builder: (context, state) {
          if(state is LoggedInSuccess)
            {
              return Container(
                width: double.infinity,
                color: Colors.blue.shade50,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.check),
                    SizedBox(height: 20,),
                    Text("Welcome Back!",style: TextStyle(fontSize: 24),)
                  ],
                ),
              );

            }
          if(state is LoggedInFail)
            {
              return InkWell(
                onTap: () {

                },
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.info_outline_rounded,size: 40,),
                      Text(state.errorMessage),
                    ],
                  ),
                ),
              );
            }
          else
            {
              return Center(child: CupertinoActivityIndicator());
            }
        }
        ),
      ),
    );
  }
}
/*ListView.builder(
                itemCount: state.products.length,
                itemBuilder: (context, index) =>
                    Padding(
                  padding: EdgeInsets.all(8),
                child: Text(state.products[index].name),
                ),
              );*/