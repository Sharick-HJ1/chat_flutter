import 'package:flutter/material.dart';

const List<Color> _colorTheme = [
  Colors.black,
  Colors.teal,
  Colors.green,
  Colors.amber,
  Colors.orange,
  Colors.deepOrange,
  Colors.brown,
  Colors.grey,
  Colors.blueGrey,
];

class AppTheme {
  final int selectColor;
  AppTheme({this.selectColor = 2})
    : assert(
        selectColor >= 0 && selectColor <= _colorTheme.length,
        'selectColor debe estar entre 0 y ${_colorTheme.length - 1}',
      );

  ThemeData theme() {
    return ThemeData(useMaterial3: true, colorSchemeSeed: _colorTheme[1]);
  }
}
