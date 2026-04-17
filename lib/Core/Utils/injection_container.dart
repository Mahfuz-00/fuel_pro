import 'package:get_it/get_it.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../Features/Common/Language/Bloc/language_bloc.dart';

final sl = GetIt.instance;

Future<void> init() async {
  //! Bloc
  sl.registerLazySingleton<LanguageBloc>(() => LanguageBloc());

  //! Later:
  // AuthBloc, DepoBloc, etc.
}