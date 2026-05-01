import 'package:injectable/injectable.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:talabat_app/core/services/local_keys_service.dart';
import 'package:talabat_app/features/list_details/data/models/list_details_model.dart';
import 'package:talabat_app/core/errors/network_exceptions.dart';


abstract class BaseListDetailsRemoteDataSource {
  Future<ListDetailsModel> getListDetails();
}


@LazySingleton(as: BaseListDetailsRemoteDataSource)
class ListDetailsRemoteDataSource implements BaseListDetailsRemoteDataSource {
 
  final SupabaseClient _supabase;
  final LocalKeysService _localKeysService;
  
  

   ListDetailsRemoteDataSource(this._localKeysService, this._supabase);



    @override
  Future<ListDetailsModel> getListDetails() async {
    try {
      return ListDetailsModel(id: 1, firstName: "Last Name", lastName: "First Name");
    } catch (error) {
     throw FailureExceptions.getException(error);
    }
  }
}
