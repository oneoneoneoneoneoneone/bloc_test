import 'dart:math';

import 'package:flutter/material.dart';

class CardData {
  final CardShape shape;
  final CardColor color;
  final int number;

  CardData({required this.shape, required this.color, required this.number});

  factory CardData.ramdomData() {
    final random = Random.secure();
    final randomShape =
        CardShape.values[random.nextInt(CardShape.values.length)];
    final randomColor =
        CardColor.values[random.nextInt(CardColor.values.length)];
    final randomNumber = random.nextInt(12);
    return CardData(
        shape: randomShape, color: randomColor, number: randomNumber);
  }
}

enum CardColor {
  black(
    name: 'black',
    value: Color.fromARGB(255, 0, 0, 0),
  ),
  red(
    name: 'red',
    value: Color.fromARGB(255, 255, 0, 0),
  );

  final String name;
  final Color value;

  const CardColor({required this.name, required this.value});

  FilterData toFilterData() {
    switch (this) {
      case CardColor.black:
        return FilterData.black;
      case CardColor.red:
        return FilterData.red;
    }
  }
}

enum CardShape {
  diamond(name: "diamond", icon: Icons.diamond),
  clovar(name: "clovar", icon: Icons.ac_unit),
  space(name: "space", icon: Icons.spa_rounded),
  hart(name: "hart", icon: Icons.favorite);

  final String name;
  final IconData icon;

  const CardShape({required this.name, required this.icon});

  FilterData toFilterData() {
    switch (this) {
      case CardShape.diamond:
        return FilterData.diamond;
      case CardShape.clovar:
        return FilterData.clovar;
      case CardShape.space:
        return FilterData.space;
      case CardShape.hart:
        return FilterData.hart;
    }
  }
}

enum FilterData {
  all(name: 'all'),
  black(name: 'black'),
  red(name: 'red'),
  diamond(name: "diamond"),
  clovar(name: "clovar"),
  space(name: "space"),
  hart(name: "hart");

  final String name;

  const FilterData({required this.name});
}
