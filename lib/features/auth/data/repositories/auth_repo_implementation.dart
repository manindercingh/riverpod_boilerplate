import '../../../../core/errors/failure.dart';
import '../../../../core/utils/dartz/either.dart';
import '../datasource/auth_data_source.dart';
import '../models/user_model.dart';

abstract class AuthRepository {
  Future<Either<Failure, UserModel?>> doLogin({
    required Map<String, dynamic> body,
  });

  Future<Either<Failure, UserModel?>> doLogoutUser({
    required Map<String, dynamic> body,
  });
}

class AuthRepoImpl implements AuthRepository {
  AuthRepoImpl({required this.dataSource});

  final AuthDataSource dataSource;

  @override
  Future<Either<Failure, UserModel?>> doLogin({
    required Map<String, dynamic> body,
  }) async {
    try {
      final data = await dataSource.logInUser(body: body);
      if (data?.success ?? false) {
        return Right(data?.data);
      }

      return Left(ServerFailure.fromResponse(data, fallbackMessage: ''));
    } catch (error) {
      return Left(ServerFailure(message: error.toString()));
    }
  }

  @override
  Future<Either<Failure, UserModel?>> doLogoutUser({
    required Map<String, dynamic> body,
  }) async {
    try {
      final data = await dataSource.logoutUser(body: body);
      if (data?.success ?? false) {
        return Right(data?.data);
      }

      return Left(ServerFailure.fromResponse(data, fallbackMessage: ''));
    } catch (error) {
      return Left(ServerFailure(message: error.toString()));
    }
  }
}
