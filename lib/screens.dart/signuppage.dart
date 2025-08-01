import 'package:cometchat_app/widgets.dart/cometchat_createuser.dart';
import 'package:cometchat_app/widgets.dart/scaffold_widget.dart';
import 'package:flutter/material.dart';

class Signup_page extends StatefulWidget {
  const Signup_page({super.key});

  @override
  State<Signup_page> createState() => _Signup_pageState();
}

class _Signup_pageState extends State<Signup_page> {
  final uidcontroller = TextEditingController();
  final namecontroller = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return scaffold_widget(
      onchange: (uid, name, user) => cometchat_createuser(user, uid, context),
      buttontext: "sign up",
      inkwelltext: "if you have an account ",
      navigator_page: "/sign in",
      name_navigator_page: "sign in",
    );
  }
}
