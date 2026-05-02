// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:supabase_flutter/supabase_flutter.dart' as _i454;


import 'package:talabat_app/features/add_item_list/data/datasources/add_item_list_remote_data_source.dart'
    as _i711;
import 'package:talabat_app/features/add_item_list/data/repositories/add_item_list_repository_data.dart'
    as _i458;
import 'package:talabat_app/features/add_item_list/domain/repositories/add_item_list_repository_domain.dart'
    as _i660;
import 'package:talabat_app/features/add_item_list/domain/use_cases/add_item_list_use_case.dart'
    as _i608;



extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt initAddItemList({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);

    gh.lazySingleton<_i711.BaseAddItemsRemoteDataSource>(
      () => _i711.AddItemsRemoteDataSource(gh<_i454.SupabaseClient>()),
    );
    gh.lazySingleton<_i660.AddItemsRepositoryDomain>(
      () => _i458.AddItemsRepositoryData(
        gh<_i711.BaseAddItemsRemoteDataSource>(),
      ),
    );
    gh.lazySingleton<_i608.AddItemsUseCase>(
      () => _i608.AddItemsUseCase(gh<_i660.AddItemsRepositoryDomain>()),

    );
    return this;
  }
}
