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
import 'package:talabat_app/core/services/local_keys_service.dart' as _i757;
import 'package:talabat_app/features/list_details/data/datasources/list_details_remote_data_source.dart'
    as _i851;
import 'package:talabat_app/features/list_details/data/repositories/list_details_repository_data.dart'
    as _i155;
import 'package:talabat_app/features/list_details/domain/repositories/list_details_repository_domain.dart'
    as _i731;
import 'package:talabat_app/features/list_details/domain/use_cases/list_details_use_case.dart'
    as _i955;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt initListDetails({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    gh.lazySingleton<_i851.BaseListDetailsRemoteDataSource>(
      () => _i851.ListDetailsRemoteDataSource(
        gh<_i757.LocalKeysService>(),
        gh<_i454.SupabaseClient>(),
      ),
    );
    gh.lazySingleton<_i731.ListDetailsRepositoryDomain>(
      () => _i155.ListDetailsRepositoryData(
        gh<_i851.BaseListDetailsRemoteDataSource>(),
      ),
    );
    gh.lazySingleton<_i955.ListDetailsUseCase>(
      () => _i955.ListDetailsUseCase(gh<_i731.ListDetailsRepositoryDomain>()),
    );
    return this;
  }
}
