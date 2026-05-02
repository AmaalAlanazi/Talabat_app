import 'package:get_storage/get_storage.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:talabat_app/core/config/env/env.dart';

Future<void> setup() async {
  //----------------------------------------------------------------------------
print("URL: ${Env.urlSupabase}");
print("KEY: ${Env.keySupabase}");
  //----------------------------------------------------------------------------
  await Supabase.initialize(url: Env.urlSupabase, anonKey: Env.keySupabase);
  //----------------------------------------------------------------------------
  await GetStorage.init();
  //----------------------------------------------------------------------------
}
