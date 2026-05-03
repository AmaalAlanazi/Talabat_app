import 'package:injectable/injectable.dart';
import 'package:multiple_result/multiple_result.dart';
import 'package:talabat_app/core/common/entities/user_entity.dart';
import 'package:talabat_app/core/errors/failure.dart';
import 'package:talabat_app/features/auth/domain/repositories/auth_repository_domain.dart';

@lazySingleton
class SignUpUseCase {
  final AuthRepositoryDomain _repositoryData;

  SignUpUseCase(this._repositoryData);
  Future<Result<UserEntity, Failure>> signUp({
    required String email,
    required String password,
    required String name,
  }) {
    return _repositoryData.signUp(email: email, password: password, name: name);
  }
}
