import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'app/router.dart';
import 'app/theme/app_theme.dart';

void main() {
  runApp(
    // ProviderScope es necesario para usar Riverpod en toda la app
    const ProviderScope(
      child: MisFinanzasApp(),
    ),
  );
}

class MisFinanzasApp extends ConsumerWidget {
  const MisFinanzasApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return MaterialApp.router(
      title: 'MisFinanzas',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      routerConfig: goRouter,
    );
  }
}
