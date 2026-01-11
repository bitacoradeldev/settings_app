import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:settings_app/preferences_key.dart';
import 'package:settings_app/theme_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Pantalla de configuración de la aplicación
/// Permite al usuario cambiar el tema, el idioma y el tamaño de fuente
class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

/// Estado de la pantalla de configuración
class _SettingsScreenState extends State<SettingsScreen> {
  // Variables para almacenar las preferencias del usuario
  String _language = 'En'; // Idioma seleccionado
  double _fontSize = 16.sp; // Tamaño de fuente actual

  /// Método que se ejecuta cuando el widget se inicializa
  /// Carga las preferencias guardadas previamente
  @override
  void initState() {
    super.initState();
    _loadPreferences();
  }

  /// Método asíncrono que carga las preferencias del usuario desde SharedPreferences
  Future<void> _loadPreferences() async {
    // Obtiene la instancia de SharedPreferences
    final prefs = await SharedPreferences.getInstance();

    // Carga las preferencias guardadas, usando valores por defecto si no existen
    setState(() {
      _language = prefs.getString(PreferencesKey.language) ?? 'En';
      _fontSize = prefs.getDouble(PreferencesKey.fontSize) ?? 16.sp;
    });
  }

  /// Método asíncrono que guarda una preferencia específica en SharedPreferences
  /// @param key: clave bajo la cual se guardará el valor
  /// @param value: valor a guardar (puede ser String o double)
  Future<void> _savePreferences(String key, dynamic value) async {
    final prefs = await SharedPreferences.getInstance();
    if (value is String) {
      // Guarda un valor de tipo String
      prefs.setString(key, value);
    } else if (value is double) {
      // Guarda un valor de tipo double
      prefs.setDouble(key, value);
    }
  }

  /// Método que construye el árbol de widgets de la pantalla de configuración
  @override
  Widget build(BuildContext context) {
    // Obtiene el ThemeProvider del árbol de widgets usando Provider
    final themeProvider = Provider.of<ThemeProvider>(context);

    return Scaffold(
      // Barra de aplicación con título
      appBar: AppBar(title: const Text('Settings')),

      // Área segura para evitar que el contenido se superponga con elementos del sistema
      body: SafeArea(
        child: Column(
          children: [
            // Control de interruptor para alternar entre modo claro y oscuro
            SwitchListTile(
              title: const Text('Dark Mode'), // Texto descriptivo
              value: themeProvider.isDarkMode, // Valor actual del interruptor
              onChanged: (_) =>
                  themeProvider.toggleTheme(), // Acción al cambiar el estado
            ),

            // Campo de selección para el idioma
            Padding(
              padding: EdgeInsets.all(16.r),
              child: DropdownButtonFormField(
                initialValue: _language, // Valor inicial seleccionado
                items: [
                  // Opciones de idioma disponibles
                  const DropdownMenuItem(value: 'En', child: Text('English')),
                  const DropdownMenuItem(value: 'Es', child: Text('Español')),
                  const DropdownMenuItem(value: 'Fr', child: Text('French')),
                ],
                // Acción cuando se selecciona un nuevo idioma
                onChanged: (language) {
                  if (language != null) {
                    // Actualiza el estado local
                    setState(() => _language = language);
                    // Guarda la preferencia en SharedPreferences
                    _savePreferences(PreferencesKey.language, language);
                  }
                },
                // Decoración del campo de formulario
                decoration: InputDecoration(label: Text('Language')),
              ),
            ),

            // Texto que muestra el tamaño de fuente actual
            Text('Font Size ${_fontSize.toStringAsFixed(0)}'),

            // Control deslizante para ajustar el tamaño de fuente
            Slider(
              value: _fontSize, // Valor actual del deslizador
              // Acción cuando se arrastra el deslizador
              onChanged: (fontSize) {
                // Actualiza el estado local
                setState(() => _fontSize = fontSize);
                // Guarda la preferencia en SharedPreferences
                _savePreferences(PreferencesKey.fontSize, fontSize);
              },
              min: 12.sp, // Valor mínimo del deslizador
              max: 30.sp, // Valor máximo del deslizador
            ),
          ],
        ),
      ),
    );
  }
}
