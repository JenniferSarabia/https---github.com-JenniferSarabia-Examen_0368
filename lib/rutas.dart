import 'package:go_router/go_router.dart';
import 'mispantallas/Inicio.dart';
import 'mispantallas/pantalla2.dart';
import 'mispantallas/pantalla3.dart';

final GoRouter routerUrba = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(name: 'inicio', path: '/', builder: (context, state) => const Inicio()),
    GoRoute(name: 'detalle', path: '/detalle', builder: (context, state) => const Pantalla2()),
    GoRoute(name: 'coleccion', path: '/coleccion', builder: (context, state) => const Pantalla3()),
  ],
);