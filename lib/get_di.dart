import 'package:flutter_bloc_test/counter/bloc/counter_bloc.dart';
import 'package:get_it/get_it.dart';

GetIt get = GetIt.instance;

initDi() {
  get.registerLazySingleton<CounterCubit>(() => CounterCubit());
}
