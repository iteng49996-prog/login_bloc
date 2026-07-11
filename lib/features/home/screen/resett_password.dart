import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/bloc/StateValue.dart';
import '../bloc/login_cubit.dart';
import '../bloc/auth_State.dart';

class ResetPasswordScreen extends StatelessWidget {
  const ResetPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => LoginCubit(),
      child: const _ResetPasswordView(),
    );
  }
}

class _ResetPasswordView extends StatefulWidget {
  const _ResetPasswordView();

  @override
  State<_ResetPasswordView> createState() => _ResetPasswordViewState();
}

class _ResetPasswordViewState extends State<_ResetPasswordView> {
  final formKey = GlobalKey<FormState>();
  final emailController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue.shade300,
        foregroundColor: Colors.white,
        title: const Center(child: Text("إعادة تعيين كلمة المرور")),
      ),
      body: BlocConsumer<LoginCubit, LoginState>(
        listener: (context, state) {
          if (state.status == StateValue.loaded) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text("تفقد بريدك الإلكتروني")),
            );
            Navigator.pop(context);
          } else if (state.status == StateValue.error) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.errorMessage ?? "حدث خطأ")),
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
                          hintText: "البريد الإلكتروني",
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) return "الرجاء إدخال البريد الإلكتروني";
                          if (!value.contains('@')) return "الرجاء إدخال بريد إلكتروني صحيح";
                          return null;
                        },
                      ),
                    ),
                  ),
                  const SizedBox(height: 25),
                  InkWell(
                    onTap: isLoading
                        ? null
                        : () {
                      if (formKey.currentState!.validate()) {
                        context.read<LoginCubit>().resetPassword(emailController.text);
                      }
                    },
                    child: Padding(
                      padding: const EdgeInsets.all(10.0),
                      child: Container(
                        color: Colors.blue,
                        height: 50,
                        width: 200,
                        child: Center(
                          child: isLoading
                              ? const CupertinoActivityIndicator(color: Colors.white)
                              : const Text("إرسال", style: TextStyle(color: Colors.white, fontSize: 20)),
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