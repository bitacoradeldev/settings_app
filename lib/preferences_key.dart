/// Clase que contiene las claves constantes utilizadas para almacenar preferencias
/// en SharedPreferences. Centraliza todas las claves para evitar errores tipográficos
/// y facilitar el mantenimiento del código.
class PreferencesKey {
  /// Clave para almacenar el estado del modo oscuro (true/false)
  static const String darkMode = 'darkMode';
  
  /// Clave para almacenar el idioma seleccionado por el usuario
  static const String language = 'language';
  
  /// Clave para almacenar el tamaño de fuente configurado por el usuario
  static const String fontSize = 'fontSize';
}

