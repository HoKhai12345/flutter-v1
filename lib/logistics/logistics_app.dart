import 'package:flutter/material.dart';

import '../login_screen.dart';
import 'data/logistics_store.dart';
import 'screens/home_shell.dart';

const brandPurple = Color.fromARGB(255, 78, 13, 151);

class LogisticsApp extends StatefulWidget {
  const LogisticsApp({super.key, this.store});

  /// Cho phép truyền store riêng (dùng trong test).
  final LogisticsStore? store;

  @override
  State<LogisticsApp> createState() => _LogisticsAppState();
}

class _LogisticsAppState extends State<LogisticsApp> {
  late final LogisticsStore _store = widget.store ?? LogisticsStore();
  String? _userEmail;

  @override
  void dispose() {
    if (widget.store == null) _store.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final email = _userEmail;

    return LogisticsScope(
      store: _store,
      child: MaterialApp(
        title: 'Quản lý Logistics',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: brandPurple),
          appBarTheme: const AppBarTheme(
            backgroundColor: brandPurple,
            foregroundColor: Colors.white,
          ),
          cardTheme: CardThemeData(
            elevation: 0.5,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ),
        home: email == null
            ? Scaffold(
                body: Container(
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        brandPurple,
                        Color.fromARGB(255, 107, 15, 168),
                      ],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                  ),
                  child: LoginScreen(
                    onLoginSuccess: (e) => setState(() => _userEmail = e),
                  ),
                ),
              )
            : HomeShell(
                userEmail: email,
                onLogout: () => setState(() => _userEmail = null),
              ),
      ),
    );
  }
}
