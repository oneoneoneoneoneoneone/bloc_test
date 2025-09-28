import 'dart:core';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_bloc_test/counter/models/card_data.dart';

// part 'counter_evnet.dart';
part 'counter_state.dart';

// Cubit 정의
class CounterCubit extends Cubit<CounterState> {
  late int _value;
  int get value => _value;

  final List<CardData> _originCards = [];
  List<CardData> _cards = [];
  List<CardData> get cards => _cards;

  final List<FilterData> _selectFilters = [];
  List<(bool, FilterData)> get selectFilters {
    return FilterData.values
        .map((value) => (_selectFilters.contains(value), value))
        .toList();
  }

  CounterCubit() : super(CounterInitState()) {
    _value = 0;
    changeFilter(FilterData.all);
  }

  void changeFilter(FilterData value) {
    emit(CounterInitState());
    if (value == FilterData.all) {
      if (_selectFilters.contains(value)) {
        _selectFilters.clear();
      } else {
        _selectFilters.clear();
        _selectFilters.addAll(FilterData.values);
      }
    } else {
      if (_selectFilters.contains(value)) {
        _selectFilters.remove(value);
      } else {
        _selectFilters.add(value);
      }
    }

    _getCards();
    emit(CounterChangeState());
  }

  void incrementCounter() {
    emit(CounterInitState());
    _value++;
    _originCards.add(CardData.ramdomData());
    _getCards();
    emit(CounterChangeState());
  }

  void decrementCounter() {
    emit(CounterInitState());
    _value--;
    if (_originCards.isNotEmpty) {
      _originCards.removeAt(0);
    } else {}
    _getCards();
    emit(CounterChangeState());
  }

  void _getCards() {
    _cards = _originCards
        .where((check) =>
            _selectFilters.contains(check.shape.toFilterData()) ||
            _selectFilters.contains(check.color.toFilterData()))
        .toList();
  }
}

// Bloc 정의
// class CounterBloc extends Bloc<CounterEvent, CounterState> {
//   CounterBloc(super.initialState) {
//     on<IncrementEvent>((event, emit) {
//       final newState = CounterState(value: state.value + 1);
//       emit(newState);
//     });
//   }
// }
