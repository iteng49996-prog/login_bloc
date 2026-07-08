import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:untitled/features/home/bloc/login_cubit.dart';
import 'package:untitled/features/home/screen/home_screen.dart';

import 'features/home/screen/login_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => LoginCubit(),),
      ],
      child: MaterialApp(
          home:Scaffold(
              body:  LoginScreen(),
          )
       ),
    );
  }
}
