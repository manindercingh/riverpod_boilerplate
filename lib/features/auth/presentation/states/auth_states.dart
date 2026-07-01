import 'package:equatable/equatable.dart';
import 'package:flutter/cupertino.dart';

enum ImageType { profile }

enum AuthAction { login, logout }

///****** Login States *******************
@immutable
sealed class AuthState extends Equatable {
  const AuthState();
}

class AuthInitial extends AuthState {
  @override
  List<Object> get props => [];
}

class AuthRefresh extends AuthState {
  final dynamic data;
  const AuthRefresh({this.data});
  @override
  List<Object> get props => [data];
}

class AuthLoading extends AuthState {
  final AuthAction action;
  const AuthLoading({required this.action});
  @override
  List<Object> get props => [action];
}

class AuthSuccess extends AuthState {
  final AuthAction action;

  const AuthSuccess({required this.action});
  @override
  List<Object> get props => [action];
}

class AuthFailed extends AuthState {
  final String error;
  final AuthAction action;

  const AuthFailed({required this.error, required this.action});

  @override
  List<Object> get props => [error, action];
}
