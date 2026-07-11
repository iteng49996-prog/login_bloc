
import 'package:untitled/core/bloc/StateValue.dart';

class LoginState {
  final StateValue status;
  final String? errorMessage;

  const LoginState({
    this.status = StateValue.init,
    this.errorMessage,
  });

  LoginState copyWith({StateValue? status, String? errorMessage}) {
    return LoginState(
      status: status ?? this.status,
      errorMessage: errorMessage,
    );
  }
}