import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../data/auth_repository.dart';
import '../../data/models/user.dart';

sealed class AuthEvent {}

class AuthStarted extends AuthEvent {}

class AuthSubmitted extends AuthEvent {
  AuthSubmitted(this.email, this.password, {required this.signUp});
  final String email;
  final String password;
  final bool signUp;
}

class AuthLoggedOut extends AuthEvent {}

sealed class AuthState extends Equatable {
  const AuthState();
  @override
  List<Object?> get props => [];
}

class AuthLoading extends AuthState {
  const AuthLoading();
}

class Authenticated extends AuthState {
  const Authenticated(this.user);
  final User user;
  @override
  List<Object?> get props => [user];
}

class Unauthenticated extends AuthState {
  const Unauthenticated([this.error]);
  final String? error;
  @override
  List<Object?> get props => [error];
}

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  AuthBloc(this._repo) : super(const AuthLoading()) {
    on<AuthStarted>((_, emit) async {
      final user = await _repo.restore();
      emit(user == null ? const Unauthenticated() : Authenticated(user));
    });
    on<AuthSubmitted>((e, emit) async {
      emit(const AuthLoading());
      try {
        final user = e.signUp
            ? await _repo.signUp(e.email, e.password)
            : await _repo.login(e.email, e.password);
        emit(Authenticated(user));
      } on AuthException catch (x) {
        emit(Unauthenticated(x.message));
      }
    });
    on<AuthLoggedOut>((_, emit) async {
      await _repo.logout();
      emit(const Unauthenticated());
    });
  }

  final AuthRepository _repo;
}