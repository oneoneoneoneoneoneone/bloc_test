import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_bloc_test/counter/models/card_data.dart';
import 'package:flutter_bloc_test/get_di.dart';

import '../bloc/counter_bloc.dart';

class CounterView extends StatefulWidget {
  final String title;
  const CounterView({super.key, required this.title});

  @override
  State<CounterView> createState() => _CounterViewState();
}

class _CounterViewState extends State<CounterView> {
  @override
  Widget build(BuildContext context) {
    // BlocListner : 상태 변화에 따라 listener를 실행
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      resizeToAvoidBottomInset: false,
      bottomNavigationBar: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              FilledButton(
                onPressed: () => get<CounterCubit>().incrementCounter(),
                child: Icon(Icons.add_circle_outline_rounded),
              ),
              FilledButton(
                onPressed: () => get<CounterCubit>().decrementCounter(),
                child: Icon(Icons.remove_circle_outline_rounded),
              ),
            ],
          ),
          Container(height: 20)
        ],
      ),
      body: Center(
        child: SingleChildScrollView(
          scrollDirection: Axis.vertical,
          child: BlocConsumer<CounterCubit, CounterState>(
              bloc: get<CounterCubit>(),
              listenWhen: (previous, current) => current is CounterChangeState,
              listener: (context, state) {
                if (get<CounterCubit>().value % 5 == 0) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('Counter is ${get<CounterCubit>().value}!'),
                    ),
                  );
                }
              },
              builder: (context, state) {
                return Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    GridView(
                      shrinkWrap: true,
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 3,
                        mainAxisSpacing: 0,
                        crossAxisSpacing: 0,
                        childAspectRatio: 5.0,
                      ),
                      children: [
                        ...get<CounterCubit>().selectFilters.map(
                              (value) => _checkBox(
                                value.$1,
                                value.$2,
                                onChanged: (checked) =>
                                    get<CounterCubit>().changeFilter(value.$2),
                              ),
                            ),
                      ],
                    ),
                    GridView.builder(
                      shrinkWrap: true,
                      itemCount: get<CounterCubit>().cards.length,
                      padding: EdgeInsets.all(40),
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        mainAxisSpacing: 20,
                        crossAxisSpacing: 20,
                        childAspectRatio: 1.0,
                      ),
                      itemBuilder: (context, index) =>
                          _cardView(get<CounterCubit>().cards[index]),
                    ),
                  ],
                );
              }),
        ),
      ),
    );
  }

  Widget _checkBox(bool checkd, FilterData filter,
          {required ValueChanged<bool?> onChanged}) =>
      Row(
        children: [
          Checkbox(value: checkd, onChanged: onChanged),
          Text(filter.name),
        ],
      );

  Widget _cardView(CardData card) => Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(4),
          border: BoxBorder.all(),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              card.shape.icon,
              color: card.color.value,
            ),
            Text(
              '${card.number}',
              style: TextStyle(
                color: card.color.value,
              ),
            )
          ],
        ),
      );
}
