import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:untitled/features/home/screen/home_screen.dart';
import 'package:untitled/features/home/bloc/login_cubit.dart';
import 'package:untitled/features/home/bloc/login_state.dart';
import '../bloc/login_cubit.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final formKey = GlobalKey<FormState>();
  final emailController = TextEditingController();
  final paswdController = TextEditingController();
  bool isLoading = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue.shade300,
        foregroundColor: Colors.white,
        title: Center(child: Text("Login"),),
      ),

      body:BlocListener<LoginCubit, LoginState>(
        listener: (context, state) {
          if (state is LoggedInSuccess) {
            setState(() => isLoading = false);
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const HomeScreen()),
            );
          }
          if (state is LoggedInFail) {
            setState(() => isLoading = false);
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const HomeScreen()),
            );
          }
        },
        child: Form(
        key: formKey,
        child: Container(

          color: Colors.white,
          width: double.infinity,
          child: Column(
            children: [
              SizedBox(height: 100,),
              Image.asset("assets/images/cubit.png",width: 200,height: 200,),
              SizedBox(height: 100,),
              Center(
                child: SizedBox(
                  width: 280,
                  child: TextFormField(
                    controller: emailController,
                    keyboardType: TextInputType.emailAddress,
                    decoration: InputDecoration(
                        filled: true,
                        fillColor: Colors.grey.shade100,
                        contentPadding: EdgeInsets.symmetric(vertical: 15, horizontal: 15),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide.none,
                        ),
                    hintText: "email"
                  ),
                    validator: (value) {
                    if(value==null || value.isEmpty)
                      {
                        return "Please Enter Email";                }
                    else if(!value.contains('@'))
                    {
                      return "Please Enter valid Email";
                    }
                    return null;
                    },
                  ),
                ),
              ),
              SizedBox(height: 15,),



              Center(
                child: SizedBox(
                  width: 280,
                  child: TextFormField(
                    controller: paswdController,
                    decoration: InputDecoration(
                        filled: true,
                        fillColor: Colors.grey.shade100,
                        contentPadding: EdgeInsets.symmetric(vertical: 15, horizontal: 15),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide.none,
                        ),
                        hintText: "password"
                  ),
                    validator: (value) {
                      if(value==null || value.isEmpty)
                      {
                        return "Please Enter password";
                      }
                      else if(value.length<8)
                      {
                        return "Please Enter more than 8 characters";
                      }
                      return null;
                    },

                  ),
                ),
              ),
              SizedBox(height: 20,),
              InkWell(
                onTap: isLoading
                    ? null
                    : () {
                  if (formKey.currentState!.validate()) {
                    setState(() => isLoading = true);
                    BlocProvider.of<LoginCubit>(context).getLogin(
                      emailController.text,
                      paswdController.text,
                    );
                  }

                },
                child: Container(
                  color: Colors.blue,
                  height: 50,
                  width: 150,
                  child: Center(
                    child: isLoading
                        ? const CupertinoActivityIndicator(color: Colors.white)
                        : const Text(
                      "Login",
                      style: TextStyle(color: Colors.white, fontSize: 20),
                    ),
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    ));
  }
}
