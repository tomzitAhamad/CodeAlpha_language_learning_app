import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class FirebaseService {
  final FirebaseFirestore firestore = FirebaseFirestore.instance;

  final FirebaseAuth auth = FirebaseAuth.instance;

  String? get userId => FirebaseAuth.instance.currentUser?.uid;

  Future<void> saveLearnedWord(String word) async {
    await firestore
        .collection('users')
        .doc(userId)
        .collection('learned_words')
        .doc(word)
        .set({'word': word, 'learnedAt': DateTime.now().toString()});
  }

  Future<void> saveQuizScore(int score) async {
    if (userId == null) return;

    await firestore.collection('scores').add({'userId': userId});
  }

  Future<void> saveUserProfile({required String email}) async {
    await firestore.collection('users').doc(userId).set({
      'email': email,
      'createdAt': DateTime.now().toString(),
    });
  }
}
