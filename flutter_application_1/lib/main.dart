import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart' show kIsWeb;

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Конфигурация Firebase, переписанная на синтаксис Dart
  await Firebase.initializeApp(
    options: const FirebaseOptions(
      apiKey: 'AIzaSyCuXnIoOj7eVAIvAYq4uXjqTdlVWYpPfoY',
      authDomain: 'mobiledevelop-f8533.firebaseapp.com',
      projectId: 'mobiledevelop-f8533',
      storageBucket: 'mobiledevelop-f8533.firebasestorage.app',
      messagingSenderId: '434702467927',
      appId: '1:434702467927:web:2137c4638b74fb058f3412',
      measurementId: 'G-TFCN6K2R4S',
    ),
  );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: AuthPage(),
    );
  }
}

class AuthPage extends StatefulWidget {
  const AuthPage({super.key});

  @override
  State<AuthPage> createState() => _AuthPageState();
}

class _AuthPageState extends State<AuthPage> {
  String _status = 'Выберите способ входа';

    Future<void> _signIn(AuthProvider provider) async {
    try {
      // На вебе открываем всплывающее окно, на Android — системный браузер
      final UserCredential credential = kIsWeb
          ? await FirebaseAuth.instance.signInWithPopup(provider)
          : await FirebaseAuth.instance.signInWithProvider(provider);

      final name = credential.user?.displayName ??
          credential.user?.email ??
          'Пользователь';

      if (!mounted) return;
      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => SecondPage(userName: name)),
      );
    } catch (e) {
      if (!mounted) return;
      setState(() => _status = 'Ошибка входа: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Страница входа')),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(_status, textAlign: TextAlign.center),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () => _signIn(GoogleAuthProvider()),
                child: const Text('Войти через Google'),
              ),
              const SizedBox(height: 10),
              ElevatedButton(
                onPressed: () => _signIn(GithubAuthProvider()),
                child: const Text('Войти через GitHub'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class SecondPage extends StatelessWidget {
  final String userName;
  const SecondPage({super.key, required this.userName});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Аккаунт')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Вы вошли как: $userName', style: const TextStyle(fontSize: 18)),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () async {
                await FirebaseAuth.instance.signOut();
                if (context.mounted) Navigator.pop(context);
              },
              child: const Text('Выйти'),
            ),
          ],
        ),
      ),
    );
  }
}