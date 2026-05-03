import 'package:multiple_result/multiple_result.dart';

import 'package:talabat_app/core/common/entities/user_entity.dart';
import 'package:talabat_app/core/errors/failure.dart';
import 'package:talabat_app/features/auth/domain/entities/login_entity.dart';

abstract class AuthRepositoryDomain {
  Future<Result<LoginEntity, Failure>> login({
    required String email,
    required String password,
  });
  Future<Result<UserEntity, Failure>> signUp({
    required String email,
    required String password,
    required String name,
  });

}
