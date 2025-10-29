import 'package:flutter/material.dart';
import 'package:machine_test/src/features/authentication/screens/user_screen.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'MACHINE TEST',
      themeMode: ThemeMode.light,
      
      home: UserScreen(),
      // home: const ProfileCreationScreen(),
    );
  }
}
