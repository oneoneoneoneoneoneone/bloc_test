import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_bloc_test/get_di.dart';

import 'counter/counter.dart';

void main() {
  // BlocObserver : 상태변화, 이벤트 로깅
  Bloc.observer = const CounterObserver();

  initDi();
  runApp(
    const MyApp(),
    // BlocProvider : 큐빗 클래스를 참조할 위젯을 감싼다.
    // MultiBlocProvider(
    //   providers: [BlocProvider(create: (_) => CounterBloc(CounterState(value: 0)))],
    //   child: const MyApp(),
    // ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const CounterPage(),
    );
  }
}

// 옵저버 객체

class CounterObserver extends BlocObserver {
  const CounterObserver();

  @override
  void onChange(BlocBase bloc, Change change) {
    super.onChange(bloc, change);
    if (kDebugMode) {
      // bloc : Cubit 클래스 네임
      // change : currentState, nextState
      print('CounterObserver Log : ${bloc.runtimeType} : $change');
    }
  }
}
