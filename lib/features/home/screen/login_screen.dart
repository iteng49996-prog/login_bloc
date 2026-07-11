import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:untitled/features/home/screen/home_screen.dart';
import 'package:untitled/features/home/screen/resett_password.dart';
import 'package:untitled/features/home/screen/sign_up.dart';
import '../../../core/bloc/StateValue.dart';
import '../bloc/login_cubit.dart';
import '../bloc/auth_State.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => LoginCubit(),
      child: const _LoginView(),
    );
  }
}

class _LoginView extends StatefulWidget {
  const _LoginView();

  @override
  State<_LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<_LoginView> {
  final formKey = GlobalKey<FormState>();
  final emailController = TextEditingController();
  final paswdController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue.shade300,
        foregroundColor: Colors.white,
        title: const Center(child: Text("Login")),
      ),
      body: BlocConsumer<LoginCubit, LoginState>(
        listener: (context, state) {
          if (state.status == StateValue.loaded) {
            Navigator.pushAndRemoveUntil(
              context,
              MaterialPageRoute(builder: (context) => const HomeScreen()),
                  (route) => false,
            );
          } else if (state.status == StateValue.error) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.errorMessage ?? "فشل تسجيل الدخول")),
            );
          }
        },
        builder: (context, state) {
          final isLoading = state.status == StateValue.loading;
          return Form(
            key: formKey,
            child: Container(
              color: Colors.white,
              width: double.infinity,
              child: Column(
                children: [
                  const SizedBox(height: 100),
                  Image.asset("assets/images/cubit.png", width: 200, height: 200),
                  const SizedBox(height: 100),
                  Center(
                    child: SizedBox(
                      width: 280,
                      child: TextFormField(
                        controller: emailController,
                        keyboardType: TextInputType.emailAddress,
                        decoration: InputDecoration(
                          filled: true,
                          fillColor: Colors.grey.shade100,
                          contentPadding: const EdgeInsets.symmetric(vertical: 15, horizontal: 15),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide.none,
                          ),
                          hintText: "email",
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return "Please Enter Email";
                          } else if (!value.contains('@')) {
                            return "Please Enter valid Email";
                          }
                          return null;
                        },
                      ),
                    ),
                  ),
                  const SizedBox(height: 15),
                  Center(
                    child: SizedBox(
                      width: 280,
                      child: TextFormField(
                        controller: paswdController,
                        obscureText: true,
                        decoration: InputDecoration(
                          filled: true,
                          fillColor: Colors.grey.shade100,
                          contentPadding: const EdgeInsets.symmetric(vertical: 15, horizontal: 15),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide.none,
                          ),
                          hintText: "password",
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return "Please Enter password";
                          } else if (value.length < 8) {
                            return "Please Enter more than 8 characters";
                          }
                          return null;
                        },
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),

                  InkWell(
                    onTap: isLoading
                        ? null
                        : () {
                      if (formKey.currentState!.validate()) {
                        context.read<LoginCubit>().getLogin(
                          emailController.text,
                          paswdController.text,
                        );
                      }
                    },
                    child: Padding(
                      padding: const EdgeInsets.all(10.0),
                      child: Container(
                        color: Colors.blue,
                        height: 50,
                        width: 150,
                        child: Center(
                          child: isLoading
                              ? const CupertinoActivityIndicator(color: Colors.white)
                              : const Text("Login", style: TextStyle(color: Colors.white, fontSize: 20)),
                        ),
                      ),
                    ),
                  ),

                  InkWell(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const SignUpScreen()),
                      );
                    },
                    child: Padding(
                      padding: const EdgeInsets.all(10.0),
                      child: Container(
                        color: Colors.blue,
                        height: 50,
                        width: 200,
                        child: const Center(
                          child: Text("Create Account", style: TextStyle(color: Colors.white, fontSize: 20)),
                        ),
                      ),
                    ),
                  ),

                  InkWell(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const ResetPasswordScreen()),
                      );
                    },
                    child: Padding(
                      padding: const EdgeInsets.all(10.0),
                      child: Container(
                        color: Colors.blue,
                        height: 50,
                        width: 200,
                        child: const Center(
                          child: Text("Forgot Password!", style: TextStyle(color: Colors.white, fontSize: 20)),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}