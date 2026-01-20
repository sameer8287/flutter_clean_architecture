import 'package:bloc/bloc.dart';
import 'package:flutter_clean_architecture/core/utiles/app_logger.dart';
import 'package:meta/meta.dart';

part 'auth_event.dart';

part 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  AuthBloc() : super(AuthInitial()) {
    on<AuthLoginRequested>(_authLoginRequested);
  }

  Future<void> _authLoginRequested(AuthEvent event, Emitter<AuthState> emit) async {
    try {
      emit(AuthLoading());
      await Future.delayed(Duration(seconds: 1));
      emit(AuthSuccess(message: "Login Success"));
    } catch (e) {
      AppLogger.e(e.toString());
      emit(AuthFailure(message: "Login Success"));
    } finally {}
  }
}
