import 'package:flutter/material.dart';
import 'package:language_learning_app/firebase_options.dart';
import 'core/routes/app_router.dart';
import 'core/theme/app_theme.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:provider/provider.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'features/vocabulary/presentation/provider/vocabulary_provider.dart';
import 'features/auth/presentation/provider/auth_provider.dart';
import 'features/flashcard/presentation/provider/flashcard_provider.dart';
import 'features/quiz/presentation/provider/quiz_provider.dart';
import 'features/progress/presentation/provider/progress_provider.dart';
import 'package:firebase_auth/firebase_auth.dart' hide AuthProvider;

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  await FirebaseAuth.instance.signInAnonymously();

  await Hive.initFlutter();
  await Hive.openBox('learned_words');
  await Hive.openBox('quiz_scores');

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(create: (_) => VocabularyProvider()),
        ChangeNotifierProvider(create: (_) => FlashcardProvider()),
        ChangeNotifierProvider(create: (_) => QuizProvider()),
        ChangeNotifierProvider(create: (_) => ProgressProvider()),
      ],

      child: MaterialApp.router(
        debugShowCheckedModeBanner: false,
        title: 'Language Learning App',
        theme: AppTheme.lightTheme,
        routerConfig: AppRouter.router,
      ),
    );
  }
}
