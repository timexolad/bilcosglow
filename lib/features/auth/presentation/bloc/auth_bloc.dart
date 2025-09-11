import 'package:bilcosglow/core/usecase/no_params.dart';
import 'package:bilcosglow/features/auth/domain/entities/user.dart';
import 'package:bilcosglow/features/auth/domain/usecases/user_login.dart';
import 'package:bilcosglow/features/auth/domain/usecases/user_sign_up.dart';
import 'package:bilcosglow/features/auth/domain/usecases/user_signout.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'auth_event.dart';
part 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final UserSignUp _userSignUp;
  final UserLogin _userLogin;
  final UserSignOut _userSignOut;
  AuthBloc({
    required UserLogin userLogin,
    required UserSignOut userSignOut,
    required UserSignUp userSignUp,
  }) : _userSignUp = userSignUp,
       _userLogin = userLogin,
       _userSignOut = userSignOut,
       super(AuthInitial()) {
    on<AuthSignUp>(_onAuthSignUp);
    on<AuthLogin>(_onAuthLogin);
    on<AuthSignOut>(_onAuthSignOut);
  }

  void _onAuthSignUp(AuthSignUp event, Emitter<AuthState> emit) async {
    emit(AuthLoading());
    final res = await _userSignUp(
      UserSignUpParams(
        email: event.email,
        password: event.password,
        name: event.name,
      ),
    );
    res.fold((l) => emit(AuthFailure(l.message)), (r) => emit(AuthSuccess(r)));
  }

  void _onAuthLogin(AuthLogin event, Emitter<AuthState> emit) async {
    emit(AuthLoading());

    final res = await _userLogin(
      UserLoginParams(email: event.email, password: event.password),
    );

    res.fold((l) => emit(AuthFailure(l.message)), (r) => emit(AuthSuccess(r)));
  }

  void _onAuthSignOut(AuthSignOut event, Emitter<AuthState> emit) async {
    emit(AuthLoading());
    final result = await _userSignOut(NoParams());
    result.fold(
      (l) => emit(AuthFailure(l.message)),
      (r) => emit(AuthSignedOut()),
    );
  }
}
