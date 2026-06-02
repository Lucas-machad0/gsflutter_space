import 'package:flutter/material.dart';
import 'package:gsflutter_space/model/detrito.dart';
import 'package:gsflutter_space/navigation/app_routes.dart';
import 'package:gsflutter_space/ui/screens/detalhe_screen.dart';
import 'package:gsflutter_space/ui/screens/home_screen.dart';
import 'package:gsflutter_space/ui/screens/intro_screen.dart';
import 'package:gsflutter_space/ui/screens/lista_screen.dart';
import 'package:gsflutter_space/ui/screens/resumo_screen.dart';
import 'package:gsflutter_space/ui/screens/splash_screen.dart';


class AppNavigation {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case AppRoutes.splash:
        return MaterialPageRoute(builder: (_) => const SplashScreen());
      case AppRoutes.intro:
        return MaterialPageRoute(builder: (_) => const IntroScreen());
      case AppRoutes.home:
        return MaterialPageRoute(builder: (_) => const HomeScreen());
      case AppRoutes.lista:
        return MaterialPageRoute(builder: (_) => const ListaScreen());
      case AppRoutes.detalhe:
        final detrito = settings.arguments as Detrito;
        return MaterialPageRoute(builder: (_) => DetalheScreen(detrito: detrito));
      case AppRoutes.resumo:
        return MaterialPageRoute(builder: (_) => const ResumoScreen());
      default:
        return MaterialPageRoute(
          builder: (_) => const Scaffold(body: Center(child: Text('Rota não encontrada'))),
        );
    }
  }
}
