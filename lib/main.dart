import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:settings_app/settings_screen.dart';
import 'package:settings_app/theme_provider.dart';

/// Función principal que inicia la aplicación Flutter
void main() {
  runApp(
    // ScreenUtilInit permite adaptar el diseño a diferentes tamaños de pantalla
    ScreenUtilInit(
      // Tamaño de diseño base (dimensiones del iPhone SE 3ra generación)
      designSize: const Size(375, 667),
      // Permite adaptación mínima del texto según el tamaño de pantalla
      minTextAdapt: true,
      // Habilita el modo de pantalla dividida
      splitScreenMode: true,
      // Constructor que crea el árbol de widgets con los proveedores de estado
      builder: (context, child) => MultiProvider(
        // Lista de proveedores de estado que estarán disponibles en toda la aplicación
        providers: [
          // ChangeNotifierProvider crea una instancia de ThemeProvider y la hace disponible
          // a través del árbol de widgets usando el patrón Provider
          ChangeNotifierProvider(create: (_) => ThemeProvider()),
        ],
        // Widget raíz de la aplicación
        child: const MainApp(),
      ),
    ),
  );
}

/// Clase principal de la aplicación que extiende StatelessWidget
/// Representa la estructura base de la aplicación Flutter
class MainApp extends StatelessWidget {
  // Constructor con parámetro opcional key (patrón Flutter estándar)
  const MainApp({super.key});

  /// Método build que construye el árbol de widgets de la aplicación
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // Obtiene el tema actual del ThemeProvider usando Provider.of
      // Esto hace que el MaterialApp se actualice automáticamente cuando cambie el tema
      theme: Provider.of<ThemeProvider>(context).currentTheme,

      // Oculta el banner de modo debug en la esquina superior derecha
      debugShowCheckedModeBanner: false,

      // Establece la pantalla de configuración como la página principal
      home: const SettingsScreen(),
    );
  }
}
