import 'package:cometchat_app/screens.dart/myhomepage.dart';
import 'package:cometchat_app/screens.dart/signin_page.dart';
import 'package:cometchat_app/screens.dart/signuppage.dart';
import 'package:cometchat_app/screens.dart/tabspage.dart';
import 'package:cometchat_app/screens.dart/messagespage.dart';
import 'package:flutter/material.dart';

void main() async {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'cometchat_uikit',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      initialRoute: "/",
      routes: {
        "/": (context) => MyHomePage(),
        "/sign up": (context) => Signup_page(),
        "/sign in": (context) => signin_page(),
        "/tabs": (context) => Tabspage(),
        "/messages": (context) => Messagespage(),
      },
    );
  }
}
