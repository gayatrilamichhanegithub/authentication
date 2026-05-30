import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/usecases/login_usecase.dart';
import 'auth_event.dart';
import 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {

  final LoginUsecase loginUsecase;

  AuthBloc(this.loginUsecase)
      : super(AuthInitial()) {

    on<LoginEvent>((event, emit) async {

      emit(AuthLoading());

      try {

        final result = await loginUsecase(
          event.email,
          event.password,
        );

        emit(AuthSuccess(result));

      } catch (e) {

        emit(AuthError(e.toString()));
      }
    });
  }
}