import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/user_models.dart';

class UserServices {
  static const String _usersKey = 'users';

  static Future<void> saveUser(UserModel user) async {
    final prefs = await SharedPreferences.getInstance();
    final usersJson = prefs.getStringList(_usersKey) ?? [];

    final userMap = {
      'name': user.name,
      'email': user.email,
      'password': user.password,
      'age': user.age,
      'phone': user.phone,
    };

    usersJson.add(jsonEncode(userMap));
    await prefs.setStringList(_usersKey, usersJson);
  }

  static Future<UserModel?> loginUser(String email, String password) async {
    final prefs = await SharedPreferences.getInstance();
    final usersJson = prefs.getStringList(_usersKey) ?? [];

    for (final userString in usersJson) {
      final userMap = jsonDecode(userString);
      if (userMap['email'] == email && userMap['password'] == password) {
        return UserModel(
          name: userMap['name'],
          email: userMap['email'],
          password: userMap['password'],
          age: userMap['age'],
          phone: userMap['phone'],
        );
      }
    }
    return null;
  }
}
