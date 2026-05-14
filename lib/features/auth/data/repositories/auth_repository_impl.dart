import 'package:firebase_auth/firebase_auth.dart';

import '../../domain/entities/user_entity.dart';
import '../../domain/repositories/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  final FirebaseAuth firebaseAuth;

  AuthRepositoryImpl(this.firebaseAuth);

  @override
  Future<UserEntity?> login(String email, String password) async {
    final result = await firebaseAuth.signInWithEmailAndPassword(
      email: email,
      password: password,
    );

    final user = result.user;

    if (user == null) return null;

    return UserEntity(uid: user.uid, email: user.email ?? '');
  }

  @override
  Future<UserEntity?> register(String email, String password) async {
    final result = await firebaseAuth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );

    final user = result.user;

    if (user == null) return null;

    return UserEntity(uid: user.uid, email: user.email ?? '');
  }

  @override
  Future<void> logout() async {
    await firebaseAuth.signOut();
  }
}
