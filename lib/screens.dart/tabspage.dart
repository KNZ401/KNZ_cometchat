import 'package:cometchat_calls_uikit/cometchat_calls_uikit.dart';
import 'package:cometchat_chat_uikit/cometchat_chat_uikit.dart';
import 'package:flutter/material.dart';

class Tabspage extends StatefulWidget {
  const Tabspage({super.key});

  @override
  State<Tabspage> createState() => _TabspageState();
}

class _TabspageState extends State<Tabspage> {
  int _selectedindex = 0;
  final PageController _pagecontroller = PageController();

  void _onitemtap(int index) {
    setState(() {
      _selectedindex = index;
    });
    _pagecontroller.jumpToPage(index);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageView(
        controller: _pagecontroller,
        onPageChanged: (index) {
          setState(() {
            _selectedindex = index;
          });
        },
        children: [
          CometChatConversations(
            showBackButton: false,
            onItemTap: (conversation) {
              Navigator.pushNamed(
                context,
                "/messages",
                arguments: {
                  "user":
                      conversation.conversationWith is User
                          ? conversation.conversationWith as User
                          : null,
                  "group":
                      conversation.conversationWith is Group
                          ? conversation.conversationWith as Group
                          : null,
                },
              );
            },
          ),
          CometChatCallLogs(),
          CometChatUsers(),
          CometChatGroups(),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.black,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.blue,
        unselectedItemColor: Colors.grey,
        currentIndex: _selectedindex,
        onTap: _onitemtap,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.chat), label: "chat"),
          BottomNavigationBarItem(icon: Icon(Icons.call), label: "calls"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "users"),
          BottomNavigationBarItem(icon: Icon(Icons.group), label: "groups"),
        ],
      ),
    );
  }
}
