import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';
import 'list_details_di.config.dart'; 

@InjectableInit(
  initializerName: 'initListDetails',
   // Optional: specify the directory to scan for injectable annotations
  generateForDir: ['lib/features/list_details'],
)
void configureListDetails(GetIt getIt) {
  getIt.initListDetails();
}
