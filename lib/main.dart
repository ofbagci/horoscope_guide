import 'package:flutter/material.dart';
import 'package:horoscope_guide/horoscope_list.dart';
import 'package:horoscope_guide/route_generator.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.pink,
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.pink,
          titleTextStyle: TextStyle(color: Colors.white, fontSize: 24),
          iconTheme: IconThemeData(color: Colors.white),
        ),
      ),
      onGenerateRoute: RouteGenerator.routeGenerator,
    );
  }
}
