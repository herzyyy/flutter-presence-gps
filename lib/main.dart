import 'package:flutter/material.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'pages/login_page.dart';
import 'theme/app_theme.dart';

void main() async {
  // Initialize locale data for Indonesian date formatting
  await initializeDateFormatting('id_ID', null);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Glosindo Connect',
      theme: AppTheme.light(),
      home: const LoginPage(),
    );
  }
}
