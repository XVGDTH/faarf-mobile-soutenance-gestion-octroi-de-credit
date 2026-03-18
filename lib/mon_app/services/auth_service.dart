import 'package:shared_preferences/shared_preferences.dart';

class AuthService {
  static const String _keyUsername = 'username';
  static const String _keyPassword = 'password';
  static const String _keyIsRegistered = 'is_registered';

  /// Sauvegarder les identifiants lors de l'inscription
  static Future<void> saveUser({
    required String username,
    required String password,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_keyUsername, username);
    await prefs.setString(_keyPassword, password);
    await prefs.setBool(_keyIsRegistered, true);
  }

  /// Récupérer le nom d'utilisateur stocké
  static Future<String?> getUsername() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_keyUsername);
  }

  /// Récupérer le mot de passe stocké
  static Future<String?> getPassword() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_keyPassword);
  }

  /// Vérifier si un utilisateur est déjà inscrit
  static Future<bool> isRegistered() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_keyIsRegistered) ?? false;
  }

  /// Vérifier les identifiants lors de la connexion
  static Future<bool> verifyCredentials({
    required String username,
    required String password,
  }) async {
    final storedUsername = await getUsername();
    final storedPassword = await getPassword();
    return username == storedUsername && password == storedPassword;
  }

  /// Déconnexion (optionnel)
  static Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_keyIsRegistered);
    // On garde username/password pour reconnexion facile
  }
}
