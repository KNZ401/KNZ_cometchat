import 'package:cometchat_app/widgets.dart/cometchat_login.dart';
import 'package:cometchat_app/widgets.dart/scaffold_widget.dart';
import 'package:flutter/material.dart';

class signin_page extends StatefulWidget {
  const signin_page({super.key});

  @override
  State<signin_page> createState() => _signin_pageState();
}

class _signin_pageState extends State<signin_page> {
  @override
  Widget build(BuildContext context) {
    return scaffold_widget(
      onchange: (uid, name, user) => cometchat_login(uid, context),
      buttontext: "sign in",
      inkwelltext: "if you do not have an account ",
      navigator_page: "/sign up",
      name_navigator_page: "sign up",
    );
  }
}
