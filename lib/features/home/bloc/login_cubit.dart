import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:untitled/features/home/bloc/login_state.dart';

class LoginCubit extends Cubit<LoginState> {
  LoginCubit() : super(InitialState());

  Future<void> getLogin(String email, String password) async {
    emit(LoggingIn());
    try {
      await Future.delayed(Duration(seconds: 2)); // محاكاة سيرفر

      if (email == "test@test.com" && password == "12345678") {
        emit(LoggedInSuccess());
      } else {
        throw Exception("Email or password is incorrect");
      }
    } catch (e) {
      emit(LoggedInFail(errorMessage: e.toString()));
    }
  }
}