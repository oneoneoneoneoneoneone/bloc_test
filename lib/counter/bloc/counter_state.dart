part of 'counter_bloc.dart';

abstract class CounterState extends Equatable {
  // final int value;
  // const CounterState({this.value = 0});
}

class CounterInitState extends CounterState {
  @override
  List<Object?> get props => [];
}

class CounterChangeState extends CounterState {
  // const CounterChangeState({required super.value});
  @override
  List<Object?> get props => [];
  // List<Object?> get props => [value];
}
