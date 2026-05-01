import 'package:multiple_result/multiple_result.dart';
import 'package:talabat_app/core/errors/failure.dart';
import 'package:talabat_app/features/list_details/domain/entities/list_details_entity.dart';

abstract class ListDetailsRepositoryDomain {
    Future<Result<ListDetailsEntity, Failure>> getListDetails();
}
