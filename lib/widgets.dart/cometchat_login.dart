import 'package:cometchat_app/data.dart/cometchat_config.dart';
import 'package:cometchat_sdk/cometchat_sdk.dart';
import 'package:flutter/material.dart';

Future<void> cometchat_login(String uid, BuildContext context) async {
  await CometChat.login(
    uid,
    Cometchatconfig.authkey,
    onSuccess: (User user) {
      debugPrint("login seccessful $user");

      Navigator.pushNamed(context, "/tabs");
    },
    onError: (CometChatException e) {
      debugPrint("login failed ${e.message}");
    },
  );
}
