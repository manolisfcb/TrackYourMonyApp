import 'package:flutter/material.dart';
import 'package:track_your_mony_app/widgets/expenses.dart';

var kColorScheme = ColorScheme.fromSeed(seedColor: const Color(0xFF6750A4));

void main() {
  runApp( MaterialApp(
        theme: ThemeData().copyWith(
          colorScheme: kColorScheme,
          appBarTheme: const AppBarTheme().copyWith(
            backgroundColor: kColorScheme.onPrimaryContainer,
            foregroundColor: kColorScheme.primaryContainer,
          ),
        ),
        home: Expenses()
    ),);

}