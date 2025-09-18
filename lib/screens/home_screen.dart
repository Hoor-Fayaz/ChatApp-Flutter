// import 'package:flutter/material.dart';
// import 'chat_screen.dart'; // Create this file

// class HomeScreen extends StatelessWidget {
//   const HomeScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     // Dummy chat list for demonstration
//     final chats = [
//       {'name': 'Hoor', 'id': 'alice_id'},
//       {'name': 'Ayni', 'id': 'bob_id'},
//       {'name': 'Ezhan', 'id': 'charlie_id'},
//     ];

//     return Scaffold(
//       appBar: AppBar(
//   title: const Text('Chats'),
//   backgroundColor: Colors.orange,
// ),
//       body: ListView.builder(
//         itemCount: chats.length,
//         itemBuilder: (context, index) {
//           final chat = chats[index];
//           return ListTile(
//             leading: const CircleAvatar(child: Icon(Icons.person)),
//             title: Text(chat['name']!),
//             onTap: () {
//               Navigator.push(
//                 context,
//                 MaterialPageRoute(
//                   builder: (_) => ChatScreen(
//                     userName: chat['name']!,
//                     userId: chat['id']!,
//                   ),
//                 ),
//               );
//             },
//           );
//         },
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert'; // For JSON encoding/decoding
import 'chat_screen.dart';

class HomeScreen extends StatefulWidget {
  final String userId; // User ID to differentiate contacts

  const HomeScreen({super.key, required this.userId});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Map<String, String>> chats = [];

  @override
  void initState() {
    super.initState();
    _loadChats(); // Load chats when the app starts
  }

  // Load chats from shared preferences
  Future<void> _loadChats() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    List<String>? chatList = prefs.getStringList('chats_${widget.userId}'); // Use unique key

    if (chatList != null) {
      setState(() {
        chats = chatList.map((chat) => Map<String, String>.from(json.decode(chat))).toList();
      });
    }
  }

  // Save chats to shared preferences
  Future<void> _saveChats() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    List<String> chatList = chats.map((chat) => json.encode(chat)).toList();
    await prefs.setStringList('chats_${widget.userId}', chatList); // Use unique key
  }

  // Function to add a new contact
  void _addNewContact() {
    String? name;
    String? id;

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text("Add New Contact"),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                decoration: const InputDecoration(labelText: "Name"),
                onChanged: (value) => name = value,
              ),
              TextField(
                decoration: const InputDecoration(labelText: "User ID"),
                onChanged: (value) => id = value,
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context); // Close dialog
              },
              child: const Text("Cancel"),
            ),
            ElevatedButton(
              onPressed: () {
                if (name != null && name!.isNotEmpty && id != null && id!.isNotEmpty) {
                  setState(() {
                    chats.add({'name': name!, 'id': id!});
                  });
                  _saveChats(); // Save chats after adding
                  Navigator.pop(context); // Close dialog after adding
                }
              },
              child: const Text("Add"),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Chats'),
        backgroundColor: Colors.orange,
        actions: [
          IconButton(
            icon: const Icon(Icons.person_add),
            onPressed: _addNewContact,
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: chats.length,
        itemBuilder: (context, index) {
          final chat = chats[index];
          return ListTile(
            leading: const CircleAvatar(child: Icon(Icons.person)),
            title: Text(chat['name']!),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => ChatScreen(
                    userName: chat['name']!,
                    userId: chat['id']!,
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
