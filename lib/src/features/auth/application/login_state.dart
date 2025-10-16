// lib/src/features/auth/application/login_state.dart

// Un enum para representar los posibles estados del proceso de login.
enum LoginStatus { initial, loading, success, error }

class LoginState {
  final LoginStatus status;
  final bool isRememberMeChecked;
  final String? errorMessage; // Para guardar un mensaje en caso de error

  const LoginState({
    this.status = LoginStatus.initial,
    this.isRememberMeChecked = false,
    this.errorMessage,
  });

  // El método copyWith ahora es más potente y nos permite actualizar
  // cualquiera de las propiedades del estado.
  LoginState copyWith({
    LoginStatus? status,
    bool? isRememberMeChecked,
    String? errorMessage,
  }) {
    return LoginState(
      status: status ?? this.status,
      isRememberMeChecked: isRememberMeChecked ?? this.isRememberMeChecked,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }
}