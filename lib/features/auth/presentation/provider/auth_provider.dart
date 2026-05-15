import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../../data/repositories/auth_repository_impl.dart';
import '../../domain/entities/user_entity.dart';
import '../../../../core/services/firebase_service.dart';

class AuthProvider extends ChangeNotifier {
  final AuthRepositoryImpl repository = AuthRepositoryImpl(
    FirebaseAuth.instance,
  );

  final firebaseService = FirebaseService();

  UserEntity? currentUser;

  bool isLoading = false;

  Future<bool> login(String email, String password) async {
    try {
      isLoading = true;
      notifyListeners();

      currentUser = await repository.login(email, password);

      isLoading = false;
      notifyListeners();

      return true;
    } catch (e) {
      isLoading = false;
      notifyListeners();

      return false;
    }
  }

  Future<bool> register(String email, String password) async {
    try {
      isLoading = true;
      notifyListeners();

      currentUser = await repository.register(email, password);
      await firebaseService.saveUserProfile(email: email);

      isLoading = false;
      notifyListeners();

      return true;
    } catch (e) {
      isLoading = false;
      notifyListeners();

      return false;
    }
  }

  Future<void> logout() async {
    await repository.logout();
    currentUser = null;
    notifyListeners();
  }
}
