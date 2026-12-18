import 'package:flutter_application_1/feature/login/repository/firebase_repo.dart';
import 'package:get_it/get_it.dart';

final sl = GetIt.instance;
Future<void> init() async {
  // Repository
  sl.registerLazySingleton<FirebaseRepo>(() => FirebaseRepo());
  
  
}
