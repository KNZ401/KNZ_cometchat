import 'package:cometchat_app/data.dart/cometchat_config.dart';
import 'package:cometchat_app/widgets.dart/cometchat_login.dart';
import 'package:flutter/material.dart';
import 'package:cometchat_sdk/cometchat_sdk.dart';

void cometchat_createuser(User user, String uid, BuildContext context) {
  CometChat.createUser(
    user,
    Cometchatconfig.authkey,
    onSuccess: (User user) async {
      debugPrint("create user successful $user");
      final loggeduser = await CometChat.getLoggedInUser();
      if (loggeduser == null) {
        await cometchat_login(uid, context);
      }
    },
    onError: (CometChatException e) async {
      if (e.message!.contains("already exists")) {
        await cometchat_login(uid, context);
      } else {
        debugPrint("create user failed with exception ${e.message}");
      }
    },
  );
}
