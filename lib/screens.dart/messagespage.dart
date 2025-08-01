import 'package:cometchat_chat_uikit/cometchat_chat_uikit.dart';
import 'package:flutter/material.dart';

class Messagespage extends StatefulWidget {
  //final User? user;
  //final Group? group;
  //const Messagespage({super.key, this.group, this.user});

  @override
  State<Messagespage> createState() => _MessagespageState();
}

class _MessagespageState extends State<Messagespage> {
  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)!.settings.arguments as Map;
    final user = args["user"];
    final group = args["group"];
    return Scaffold(
      appBar: CometChatMessageHeader(
        user: user, //widget.user, //user,
        group: group, //widget.group, //group,
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: CometChatMessageList(
                user: user, //widget.user, //user,
                group: group, //widget.group, //group,
              ),
            ),
            CometChatMessageComposer(
              user: user, //widget.user, //user,
              group: group, //widget.group, //group,
            ),
          ],
        ),
      ),
    );
  }
}
