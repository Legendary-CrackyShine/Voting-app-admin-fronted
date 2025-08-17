import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:voting_admin/pages/ContestactPage.dart';
import 'package:voting_admin/pages/CountdownExample.dart';
import 'package:voting_admin/pages/HomePage.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final GoRouter router = GoRouter(
      // routes: [GoRoute(path: "/", builder: (context, state) => FlashPage())],
      routes: [
        GoRoute(path: "/", builder: (context, state) => CountdownExample()),
      ],
    );
    return MaterialApp.router(
      routerConfig: router,
      debugShowCheckedModeBanner: false,
    );
  }
}
