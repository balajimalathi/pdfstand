import 'package:flutter/material.dart';
import 'package:pdfstand/modules/splash/splash.view.dart';
import 'package:pdfstand/product/navigation/route_middleware.dart';
import 'package:qlevar_router/qlevar_router.dart';

class Nav {
  static const root = '/';
  static const app = '/app';
  static const home = '/home';
}

/// Navigation Route which generate the routes
/// All the routes have to be declared in this file.
///
/// [Navigator] can also be used in the framework to enable the flexibility,
/// when you don't want to use the [RouterGenerator]
///
/// [RouterGenerator.instance] should be called followed by the [Router] to
/// navigate
///
class RouterGenerator {
  static const app = 'App';

  final routes = [
    QRoute(
      name: Nav.root,
      path: '/',
      builder: () => SplashView(title: 'Root'),
      middleware: [AuthMiddleware()],
    ),
    QRoute(
      name: Nav.app,
      path: '/app',
      builder: () => SplashView(title: 'app'),
      children: [
        QRoute(
          name: Nav.home,
          path: '/home',
          builder: () => SplashView(title: 'home'),
        ),
      ],
    ),
  ];
}
