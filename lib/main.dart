import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'config_tema.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => ThemeProvider(),
      child: const AppUrbaFlow(),
    ),
  );
}