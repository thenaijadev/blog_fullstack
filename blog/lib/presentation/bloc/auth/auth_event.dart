import 'package:equatable/equatable.dart';

abstract class AuthEvent extends Equatable {
  const AuthEvent();

  @override
  List<Object> get props => [];
}

class SignInRequested extends AuthEvent {
  final String email;
  final String password;

  const SignInRequested({
    required this.email,
    required this.password,
  });

  @override
  List<Object> get props => [email, password];
}

class SignUpRequested extends AuthEvent {
  final String email;
  final String password;
  final String? name;

  const SignUpRequested({
    required this.email,
    required this.password,
    this.name,
  });

  @override
  List<Object> get props => [email, password, name ?? ''];
}

class SignOutRequested extends AuthEvent {
  const SignOutRequested();
}

class CheckAuthStatus extends AuthEvent {
  const CheckAuthStatus();
}

class VerifyEmailRequested extends AuthEvent {
  final String code;
  final String email;

  const VerifyEmailRequested({
    required this.code,
    required this.email,
  });

  @override
  List<Object> get props => [code, email];
}

class ResendVerificationRequested extends AuthEvent {
  final String email;

  const ResendVerificationRequested({required this.email});

  @override
  List<Object> get props => [email];
}

