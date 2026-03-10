import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:flutter_avatars/ui/login.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized(); // Obligatoire pour async main
  /*await dotenv.load(fileName: ".env");

  await Supabase.initialize(
    url: dotenv.env['SUPABASE_URL']!,
    anonKey: dotenv.env['SUPABASE_ANON_KEY']!,
  );
  */
  await Supabase.initialize(
    url: 'https://vcipspvnxddutpxxxynx.supabase.co'!,
    anonKey:
        'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InZjaXBzcHZueGRkdXRweHh4eW54Iiwicm9sZSI6ImFub24iLCJpYXQiOjE3NzMxNDI2ODEsImV4cCI6MjA4ODcxODY4MX0.gjtXlW-C7J0AkVb2IlJxTRwBvEe5IAjgKM7hS_y42AI'!,
  );
  runApp(const MyApp());
}

// Instance globale du client Supabase
final supabase = Supabase.instance.client;

// Définition de MyApp
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Avatars',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const LoginScreen(), // Assure-toi que LoginScreen est un Widget
    );
  }
}

// Extension utilitaire pour afficher des messages
extension ContextExtension on BuildContext {
  void showSnackBar(String message, {bool isError = false}) {
    ScaffoldMessenger.of(this).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: isError
            ? Theme.of(this).colorScheme.error
            : Theme.of(this).snackBarTheme.backgroundColor,
      ),
    );
  }
}
