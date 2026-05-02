
import 'package:injectable/injectable.dart';
import 'package:multiple_result/multiple_result.dart';
import 'package:talabat_app/core/common/entities/user_entity.dart';
import 'package:talabat_app/core/common/models/models/user_model.dart';
import 'package:talabat_app/core/errors/failure.dart';
import 'package:talabat_app/core/errors/network_exceptions.dart';
import 'package:talabat_app/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:talabat_app/features/auth/data/models/login_model.dart';
import 'package:talabat_app/features/auth/domain/entities/login_entity.dart';
import 'package:talabat_app/features/auth/domain/repositories/auth_repository_domain.dart';

@LazySingleton(as: AuthRepositoryDomain)
class AuthRepositoryData implements AuthRepositoryDomain {
  final BaseAuthRemoteDataSource remoteDataSource;

  AuthRepositoryData(this.remoteDataSource);

  @override
  Future<Result<LoginEntity, Failure>> login({
    required String email,
    required String password,
  }) async {
    try {
      final user = await remoteDataSource.login(
        email: email,
        password: password,
      );

      return Success(user.toEntity());

    } catch (error) {
      return Error(FailureExceptions.getException(error));
    }
  }


  @override
  Future<Result<UserEntity, Failure>> signUp({
    required String email,
    required String password,
    required String name,
  }) async {
    try {
      final result = await remoteDataSource.signUp(
        email: email,
        password: password,
        name: name,
      );

      return Success(result.toEntity());
    } catch (e) {
      return Error(FailureExceptions.getException(e));
    }
  }

}
