import '../../../../core/errors/failure.dart';
import '../../../../core/utils/dartz/either.dart';
import '../../data/models/user_model.dart';
import '../../data/repositories/auth_repo_implementation.dart';

abstract class AuthUseCase {
  Future<Either<Failure, UserModel?>> callLogin({
    required Map<String, dynamic> body,
  });

  Future<Either<Failure, UserModel?>> callLogoutUser({
    required Map<String, dynamic> body,
  });
}

class AuthUseCaseImpl implements AuthUseCase {
  AuthUseCaseImpl({required this.repository});

  final AuthRepository repository;

  @override
  Future<Either<Failure, UserModel?>> callLogin({
    required Map<String, dynamic> body,
  }) async {
    final result = await repository.doLogin(body: body);
    return result.fold(Left.new, Right.new);
  }

  @override
  Future<Either<Failure, UserModel?>> callLogoutUser({
    required Map<String, dynamic> body,
  }) async {
    final result = await repository.doLogoutUser(body: body);
    return result.fold(Left.new, Right.new);
  }
}
