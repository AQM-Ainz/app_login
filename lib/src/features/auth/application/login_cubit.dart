// lib/src/features/auth/application/login_cubit.dart

import 'package:flutter_bloc/flutter_bloc.dart';
import 'login_state.dart';

class LoginCubit extends Cubit<LoginState> {
  // El Cubit se inicializa con el estado por defecto definido en LoginState.
  LoginCubit() : super(const LoginState());

  /// Actualiza el estado de la casilla "Recordarme".
  void toggleRememberMe(bool newValue) {
    emit(state.copyWith(isRememberMeChecked: newValue));
  }

  /// Gestiona el flujo completo del proceso de inicio de sesión.
  Future<void> login(String email, String password) async {
    // 1. Emitir estado de carga para que la UI pueda mostrar un indicador.
    emit(state.copyWith(status: LoginStatus.loading));

    // 2. Simular un retraso de red de 2 segundos.
    await Future.delayed(const Duration(seconds: 2));

    // 3. Validar las credenciales y emitir el estado de éxito o error.
    if (email == 'test@javerage.com' && password == 'Secret0') {
      emit(state.copyWith(status: LoginStatus.success));
    } else {
      emit(state.copyWith(
        status: LoginStatus.error,
        errorMessage: 'Invalid credentials. Please try again.',
      ));
      
      // Después de un error, volvemos al estado inicial para que el usuario
      // pueda volver a intentarlo y el botón se reactive.
      await Future.delayed(const Duration(seconds: 1));
      emit(state.copyWith(status: LoginStatus.initial));
    }
  }
}