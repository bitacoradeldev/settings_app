import 'package:flutter/material.dart';
import 'package:settings_app/preferences_key.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Clase que gestiona el estado del tema de la aplicación (claro/oscuro)
/// Implementa el patrón ChangeNotifier para notificar a los widgets cuando cambia el estado
class ThemeProvider with ChangeNotifier {
  // Variable privada que almacena el estado actual del tema
  bool _isDarkMode = false;

  // Instancia de SharedPreferences para persistir la configuración
  late SharedPreferences _prefs;

  /// Constructor que inicializa el proveedor de temas
  ThemeProvider() {
    _init();
  }

  /// Getter que devuelve el estado actual del tema (true = oscuro, false = claro)
  bool get isDarkMode => _isDarkMode;

  /// Getter que devuelve el tema actual basado en el estado de _isDarkMode
  /// Retorna ThemeData.dark() si está en modo oscuro, ThemeData.light() si está en modo claro
  ThemeData get currentTheme =>
      _isDarkMode ? ThemeData.dark() : ThemeData.light();

  /// Método privado que inicializa el proveedor de temas
  /// Carga la configuración guardada previamente en SharedPreferences
  Future<void> _init() async {
    // Obtiene la instancia de SharedPreferences de forma asíncrona
    _prefs = await SharedPreferences.getInstance();

    // Carga el valor guardado del modo oscuro, por defecto es false (modo claro)
    _isDarkMode = _prefs.getBool(PreferencesKey.darkMode) ?? false;

    // Notifica a todos los widgets que escuchan este proveedor que el estado ha cambiado
    notifyListeners();
  }

  /// Método que alterna entre el modo claro y oscuro
  /// Guarda el nuevo estado en SharedPreferences para persistencia
  Future<void> toggleTheme() async {
    // Cambia el estado del tema (de true a false o viceversa)
    _isDarkMode = !_isDarkMode;

    // Guarda el nuevo estado en SharedPreferences usando la clave definida en PreferencesKey
    await _prefs.setBool(PreferencesKey.darkMode, _isDarkMode);

    // Notifica a los widgets que el estado ha cambiado para que se actualicen
    notifyListeners();
  }
}
