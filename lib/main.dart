import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pdfstand/core/storage/storage_manager.dart';
import 'package:pdfstand/product/navigation/route_generator.dart';
import 'package:pdfstand/product/theme/app_colors.dart';
import 'package:pdfstand/product/theme/app_theme.dart';
import 'package:qlevar_router/qlevar_router.dart';
import 'package:toastification/toastification.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  StorageManager.preferencesInit();

  runApp(ProviderScope(observers: [], child: MyApp()));
}

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeMode = ref.watch(appThemeProvider);
    return ToastificationWrapper(
      child: MaterialApp.router(
        title: 'Flutter TDD',
        theme: AppTheme.lightTheme,
        darkTheme: AppTheme.darkTheme,
        themeMode: themeMode,
        routeInformationParser: QRouteInformationParser(),
        routerDelegate: QRouterDelegate(RouterGenerator().routes),
        debugShowCheckedModeBanner: false,
      ),
    );
  }
}
