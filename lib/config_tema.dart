import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'rutas.dart';

class ThemeProvider with ChangeNotifier {
  ThemeMode _themeMode = ThemeMode.light;
  ThemeMode get themeMode => _themeMode;
  void toggleTheme() => { _themeMode = (_themeMode == ThemeMode.light ? ThemeMode.dark : ThemeMode.light), notifyListeners() };
}

class AppUrbaFlow extends StatelessWidget {
  const AppUrbaFlow({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      routerConfig: routerUrba,
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        primaryColor: const Color(0xFF004691),
        scaffoldBackgroundColor: const Color(0xFFE1E9F8), // Tu azul claro de fondo
      ),
      themeMode: context.watch<ThemeProvider>().themeMode,
    );
  }
}