import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart' show StateNotifierProvider;

import '../../data/datasource/auth_data_source.dart';
import '../../data/repositories/auth_repo_implementation.dart';
import '../../domain/usecases/auth_usecase.dart';
import '../states/auth_states.dart';
import 'notifiers/auth_notifiers.dart';

// Define a Provider for AuthDataSource
final authDataProvider = Provider.autoDispose<AuthDataSource>(
  (ref) => AuthDataSourceImpl(),
);

// Define a Provider for AuthRepository
final authRepoProvider = Provider.autoDispose<AuthRepository>((ref) {
  final dataSource = ref.watch(authDataProvider);
  return AuthRepoImpl(dataSource: dataSource);
});

// Define a Provider for AuthUseCase
final authUseCaseProvider = Provider.autoDispose<AuthUseCase>((ref) {
  final repository = ref.watch(authRepoProvider);
  return AuthUseCaseImpl(repository: repository);
});

// Define a StateNotifierProvider for LoginNotifier
final loginProvider =
    StateNotifierProvider.autoDispose<AuthNotifier, AuthState>((ref) {
      final authUseCase = ref.watch(authUseCaseProvider);
      return AuthNotifier(authUseCase: authUseCase);
    });
