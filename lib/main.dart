import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:voting_admin/pages/ContestactPage.dart';
import 'package:voting_admin/pages/FlashPage.dart';
import 'package:voting_admin/pages/HomePage.dart';
import 'package:voting_admin/pages/LoginPage.dart';
import 'package:voting_admin/pages/ScorePage.dart';
import 'package:voting_admin/pages/UserPage.dart';
import 'package:voting_admin/providers/ContestantProvider.dart';
import 'package:voting_admin/providers/EventProvider.dart';
import 'package:voting_admin/providers/UserProvider.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => Userprovider()),
        ChangeNotifierProvider(create: (context) => Eventprovider()),
        ChangeNotifierProvider(create: (context) => Contestantprovider()),
      ],
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final GoRouter router = GoRouter(
      routes: [
        GoRoute(path: "/", builder: (context, state) => FlashPage()),
        // GoRoute(path: "/", builder: (context, state) => ContestactPage()),
        GoRoute(path: "/login", builder: (context, state) => LoginPage()),
        GoRoute(path: "/home", builder: (context, state) => HomePage()),
        GoRoute(path: "/cont", builder: (context, state) => ContestactPage()),
        GoRoute(path: "/user", builder: (context, state) => UserPage()),
        GoRoute(path: "/score", builder: (context, state) => ScorePage()),
      ],
    );
    return MaterialApp.router(
      routerConfig: router,
      debugShowCheckedModeBanner: false,
    );
  }
}
