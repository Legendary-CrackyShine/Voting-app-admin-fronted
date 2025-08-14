import 'dart:io';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:voting_admin/pages/FlashPage.dart';
import 'package:voting_admin/pages/HomePage.dart';
import 'package:window_size/window_size.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  if (Platform.isWindows || Platform.isMacOS || Platform.isLinux) {
    const MySize = Size(1024, 600);
    setWindowMinSize(MySize);
  }
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final GoRouter router = GoRouter(
      // routes: [GoRoute(path: "/", builder: (context, state) => FlashPage())],
      routes: [GoRoute(path: "/", builder: (context, state) => HomePage())],
    );
    return MaterialApp.router(
      routerConfig: router,
      debugShowCheckedModeBanner: false,
    );
  }
}
