import 'package:flutter/material.dart';

import 'pages/login_page.dart';
import 'theme/app_theme.dart';

void main() {
  runApp(const JinghuHubApp());
}

class JinghuHubApp extends StatelessWidget {
  const JinghuHubApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: '镜湖-hub',
      theme: AppTheme.light(),
      home: const LoginPage(),
    );
  }
}
