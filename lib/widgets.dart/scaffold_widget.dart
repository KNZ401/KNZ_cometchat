import 'package:cometchat_app/widgets.dart/textfield_widget.dart';
import 'package:cometchat_sdk/models/user.dart';
import 'package:flutter/material.dart';

class scaffold_widget extends StatefulWidget {
  Function(String uid, String name, User user) onchange;
  String buttontext;
  String inkwelltext;
  String navigator_page;
  String name_navigator_page;
  scaffold_widget({
    required this.onchange,
    required this.buttontext,
    required this.inkwelltext,
    required this.navigator_page,
    required this.name_navigator_page,
  });

  @override
  State<scaffold_widget> createState() => _scaffold_widgetState();
}

class _scaffold_widgetState extends State<scaffold_widget> {
  final uidcontroller = TextEditingController();
  final namecontroller = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 231, 225, 225),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset("images/cometchat.png"),
            SizedBox(height: 15),
            Text(
              "cometchat_knz",
              style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 25),
            Textfield_widget(
              obsecuretext: false,
              hinttext: "uid or email",
              controller: uidcontroller,
            ),

            SizedBox(height: 15),
            Textfield_widget(
              obsecuretext: false,
              hinttext: "name",
              controller: namecontroller,
            ),
            SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: TextButton(
                onPressed: () {
                  String uid = uidcontroller.text.trim();
                  String name = namecontroller.text.trim();
                  User user = User(uid: uid, name: name);
                  widget.onchange(uid, name, user);
                },
                child: Text(
                  widget.buttontext,
                  style: TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                    fontSize: 20,
                  ),
                ),
                style: TextButton.styleFrom(backgroundColor: Colors.blue),
              ),
            ),
            SizedBox(height: 90),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  widget.inkwelltext,
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                InkWell(
                  onTap: () {
                    Navigator.pushNamed(context, widget.navigator_page);
                  },
                  child: Text(
                    widget.name_navigator_page,
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      decoration: TextDecoration.underline,
                      color: Colors.blue,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
