
class LoginState {

}

class InitialState extends LoginState{

}

class LoggingIn extends LoginState{

}

class LoggedInSuccess extends LoginState{

}
class LoggedInFail extends LoginState{
  final String errorMessage;
  LoggedInFail( {required this.errorMessage});
}
