
import 'package:injectable/injectable.dart';
import 'package:multiple_result/multiple_result.dart';
import 'package:talabat_app/core/errors/network_exceptions.dart';
import 'package:talabat_app/core/errors/failure.dart';
import 'package:talabat_app/features/list_details/domain/entities/list_details_entity.dart';

import 'package:talabat_app/features/list_details/data/datasources/list_details_remote_data_source.dart';
import 'package:talabat_app/features/list_details/data/models/list_details_model.dart';
import 'package:talabat_app/features/list_details/domain/repositories/list_details_repository_domain.dart';

@LazySingleton(as: ListDetailsRepositoryDomain)
class ListDetailsRepositoryData implements ListDetailsRepositoryDomain{
  final BaseListDetailsRemoteDataSource remoteDataSource;


  ListDetailsRepositoryData(this.remoteDataSource);

@override
  Future<Result<ListDetailsEntity, Failure>> getListDetails() async {
    try {
      final response = await remoteDataSource.getListDetails();
      return Success(response.toEntity());
    } catch (error) {
      return Error(FailureExceptions.getException(error));
    }
  }
}
