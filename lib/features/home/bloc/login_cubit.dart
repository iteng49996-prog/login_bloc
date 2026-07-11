import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/bloc/StateValue.dart';
import 'auth_State.dart';

class LoginCubit extends Cubit<LoginState> {
  LoginCubit() : super(const LoginState());

  Future<void> getLogin(String email, String password) async {
    emit(state.copyWith(status: StateValue.loading));
    try {
      // TODO: نداء API تسجيل الدخول
      await Future.delayed(const Duration(seconds: 2));

      if (email.isEmpty || password.isEmpty) {
        throw Exception("البريد الإلكتروني أو كلمة المرور خاطئة");
      }

      emit(state.copyWith(status: StateValue.loaded));
    } catch (e) {
      emit(state.copyWith(
        status: StateValue.error,
        errorMessage: e.toString().replaceFirst('Exception: ', ''),
      ));
    }
  }

  Future<void> signUp({
    required String name,
    required String phone,
    required String email,
    required String password,
    required String birthDate,
    required String gender,
  }) async {
    emit(state.copyWith(status: StateValue.loading));
    try {
      // TODO: نداء API إنشاء حساب
      await Future.delayed(const Duration(seconds: 2));

      if (name.isEmpty || email.isEmpty || password.isEmpty) {
        throw Exception("يرجى تعبئة كل الحقول");
      }

      emit(state.copyWith(status: StateValue.loaded));
    } catch (e) {
      emit(state.copyWith(
        status: StateValue.error,
        errorMessage: e.toString().replaceFirst('Exception: ', ''),
      ));
    }
  }

  Future<void> resetPassword(String email) async {
    emit(state.copyWith(status: StateValue.loading));
    try {
      // TODO: نداء API استعادة كلمة المرور
      await Future.delayed(const Duration(seconds: 2));

      if (email.isEmpty || !email.contains('@')) {
        throw Exception("يرجى إدخال بريد إلكتروني صحيح");
      }

      emit(state.copyWith(status: StateValue.loaded));
    } catch (e) {
      emit(state.copyWith(
        status: StateValue.error,
        errorMessage: e.toString().replaceFirst('Exception: ', ''),
      ));
    }
  }
}