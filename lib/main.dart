import 'package:flutter/material.dart';
import 'core/app_theme.dart';
import 'screens/home/home_shell.dart';

void main() {
  runApp(const InboundNewsApp());
}

class InboundNewsApp extends StatelessWidget {
  const InboundNewsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Inbound News',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      home: const HomeShell(),
    );
  }
}
