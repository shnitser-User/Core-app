import 'package:flutter/material.dart';
import 'controllers/shnit_controller.dart';
import 'theme/shnit_theme.dart';
import 'views/shnit_navigation_shell.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const ShnitApp());
}

/// Кореневий віджет застосунку SHNIT із підключеною неоновою темою.
class ShnitApp extends StatefulWidget {
  const ShnitApp({super.key});

  @override
  State<ShnitApp> createState() => _ShnitAppState();
}

class _ShnitAppState extends State<ShnitApp> {
  late final ShnitController _controller;

  @override
  void initState() {
    super.initState();
    _controller = ShnitController();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SHNIT',
      debugShowCheckedModeBanner: false,
      theme: ShnitTheme.darkTheme,
      darkTheme: ShnitTheme.darkTheme,
      themeMode: ThemeMode.dark,
      home: ShnitNavigationShell(controller: _controller),
    );
  }
}
