import 'package:equatable/equatable.dart';

abstract class AuthEvent extends Equatable {
  const AuthEvent();

  @override
  List<Object?> get props => [];
}

class AuthStarted extends AuthEvent {}

class AuthLoginRequested extends AuthEvent {
  final String email;
  final String password;

  const AuthLoginRequested({required this.email, required this.password});

  @override
  List<Object?> get props => [email, password];
}

class AuthSignupRequested extends AuthEvent {
  final String email;
  final String password;
  final String name;
  final String role;

  const AuthSignupRequested({
    required this.email,
    required this.password,
    required this.name,
    this.role = 'user',
  });

  @override
  List<Object?> get props => [email, password, name, role];
}

class AuthLogoutRequested extends AuthEvent {}
