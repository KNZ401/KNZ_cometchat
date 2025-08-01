import 'package:cometchat_app/data.dart/cometchat_config.dart';
import 'package:cometchat_app/screens.dart/signuppage.dart';
import 'package:cometchat_calls_uikit/cometchat_calls_uikit.dart';
import 'package:cometchat_chat_uikit/cometchat_chat_uikit.dart';
import 'package:flutter/material.dart';

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  Future<void> _inatializeandlogin() async {
    AppSettings appsettings =
        (AppSettingsBuilder()
              ..subscriptionType = CometChatSubscriptionType.allUsers
              ..region = Cometchatconfig.region
              ..autoEstablishSocketConnection = true)
            .build();
    await CometChat.init(
      Cometchatconfig.appid,
      appsettings,
      onSuccess: (String successmess) {
        debugPrint("inatialization completed successfully $successmess");
      },
      onError: (CometChatException excp) {
        debugPrint("inatialization failed with exception: ${excp.message}");
      },
    );
    final uikitsettings =
        UIKitSettingsBuilder()
          ..subscriptionType = CometChatSubscriptionType.allUsers
          ..autoEstablishSocketConnection = true
          ..appId = Cometchatconfig.appid
          ..region = Cometchatconfig.region
          ..authKey = Cometchatconfig.authkey
          ..extensions = CometChatUIKitChatExtensions.getDefaultExtensions()
          ..callingExtension = CometChatCallingExtension();

    await CometChatUIKit.init(uiKitSettings: uikitsettings.build());
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<void>(
      future: _inatializeandlogin(),
      builder: (ctx, snap) {
        if (snap.connectionState != ConnectionState.done) {
          return const Scaffold(
            body: SafeArea(child: Center(child: CircularProgressIndicator())),
          );
        }
        if (snap.hasError) {
          return Scaffold(
            body: SafeArea(
              child: Center(
                child: Text(
                  "error is ${snap.error}",
                  textAlign: TextAlign.center,
                ),
              ),
            ),
          );
        }
        return const Signup_page();
      },
    );
  }
}
