import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:genkart/core/config/app_theme.dart';
import 'package:genkart/core/config/firebase_options.dart';
import 'package:genkart/core/widgets/auth_wrapper.dart';

void main() async {
  // Ensure binding is ready before any async calls
  WidgetsFlutterBinding.ensureInitialized();

  // Capture all uncaught Flutter framework errors so we can surface them on web
  FlutterError.onError = (FlutterErrorDetails details) {
    FlutterError.dumpErrorToConsole(details);
  };

  // Guard against unhandled async errors that would otherwise result in a blank page
  await runZonedGuarded<Future<void>>(() async {
    try {
      // Initialize Firebase (web/mobile)
      await Firebase.initializeApp(
        options: DefaultFirebaseOptions.currentPlatform,
      );

      runApp(const MyApp());
    } catch (e, st) {
      // Log to console for DevTools and show a friendly error UI instead of a blank screen
      debugPrint('Firebase initialization failed: $e');
      debugPrintStack(stackTrace: st);
      runApp(ErrorApp(error: e, stackTrace: st));
    }
  }, (error, stack) {
    // Last-chance error handler
    debugPrint('Uncaught zone error: $error');
    debugPrintStack(stackTrace: stack);
  });
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Genkart',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      home: const AuthWrapper(),
    );
  }
}

/// Minimal error UI shown when app fails to initialize (prevents blank page on web).
class ErrorApp extends StatelessWidget {
  final Object? error;
  final StackTrace? stackTrace;

  const ErrorApp({super.key, this.error, this.stackTrace});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Genkart – Error',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: Scaffold(
        body: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 720),
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'We couldn\'t start the app',
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'An error occurred during initialization. If you\'re on web, open the browser console (F12 → Console) for details.',
                  ),
                  if (kDebugMode && error != null) ...[
                    const SizedBox(height: 16),
                    Text('Error: $error'),
                    const SizedBox(height: 8),
                    Text(stackTrace?.toString() ?? ''),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
