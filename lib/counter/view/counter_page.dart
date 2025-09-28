import 'package:flutter/material.dart';
import 'package:flutter_bloc_test/counter/view/counter_view.dart';

class CounterPage extends StatelessWidget {
  const CounterPage({super.key});

  @override
  Widget build(BuildContext context) {
    return CounterView(title: 'Flutter Demo Home Page');
  }
}
