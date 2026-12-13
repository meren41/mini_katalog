import 'package:flutter/material.dart';

import 'routes.dart';
import 'theme/app_theme.dart';
import 'widgets/phone_frame.dart';

void main() {
  runApp(const MiniKatalogApp());
}

/// Uygulamanın kök widget'ı.
class MiniKatalogApp extends StatelessWidget {
  const MiniKatalogApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Tema modu değişince MaterialApp yeniden çizilir.
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: ThemeController.instance,
      builder: (context, mode, _) {
        return MaterialApp(
          title: StoreInfo.name,
          debugShowCheckedModeBanner: false,
          theme: AppTheme.light,
          darkTheme: AppTheme.dark,
          themeMode: mode,
          initialRoute: AppRoutes.home,
          onGenerateRoute: AppRoutes.onGenerateRoute,
          // Chrome/Windows'ta uygulamayı telefon çerçevesi içinde göster.
          builder: (context, child) =>
              PhoneFrame.enabled ? PhoneFrame(child: child!) : child!,
        );
      },
    );
  }
}
