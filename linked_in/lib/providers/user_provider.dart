import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/user_model.dart';

class UserProvider with ChangeNotifier {
  UserModel? _user;
  bool _isLoggedIn = false;

  UserModel? get user => _user;
  bool get isLoggedIn => _isLoggedIn;

  UserProvider() {
    _loadUser();
  }

  Future<void> _loadUser() async {
    final prefs = await SharedPreferences.getInstance();
    final name = prefs.getString('user_name') ?? 'John Doe';
    final headline = prefs.getString('user_headline') ?? 'Software Engineer';
    final bio = prefs.getString('user_bio') ?? 'Passionate about building great apps.';
    
    _user = UserModel(
      id: '1',
      name: name,
      headline: headline,
      bio: bio,
      profileImageUrl: 'https://via.placeholder.com/150',
    );
    _isLoggedIn = prefs.getBool('is_logged_in') ?? false;
    notifyListeners();
  }

  Future<void> login(String email, String password) async {
    // Mock login
    _isLoggedIn = true;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('is_logged_in', true);
    notifyListeners();
  }

  Future<void> logout() async {
    _isLoggedIn = false;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('is_logged_in', false);
    notifyListeners();
  }

  Future<void> updateProfile(String name, String headline, String bio) async {
    if (_user != null) {
      _user = _user!.copyWith(name: name, headline: headline, bio: bio);
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('user_name', name);
      await prefs.setString('user_headline', headline);
      await prefs.setString('user_bio', bio);
      notifyListeners();
    }
  }
}
