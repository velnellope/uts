// chat.dart
import 'package:flutter/material.dart';
import 'chat_screen.dart';

class ChatTab extends StatelessWidget {
  final List<String> lecturers;
  final Map<String, List<String>> chats;

  const ChatTab({super.key, required this.lecturers, required this.chats});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(12),
      child: Column(children: [
        Align(alignment: Alignment.centerLeft, child: Text('Chats', style: Theme.of(context).textTheme.titleMedium)),
        const SizedBox(height: 8),
        Expanded(
          child: ListView(
            children: lecturers.map((lect) {
              final messages = chats[lect] ?? [];
              return Card(
                color: Colors.white,
                child: ListTile(
                  leading: CircleAvatar(child: Text(lect.split(' ').last[0])),
                  title: Text(lect),
                  subtitle: Text(messages.isNotEmpty ? messages.last : 'Belum ada pesan'),
                  trailing: ElevatedButton(
                    style: ElevatedButton.styleFrom(backgroundColor: Colors.pink.shade600),
                    child: const Text('Open'),
                    onPressed: () {
                      Navigator.push(context, MaterialPageRoute(builder: (_) => ChatScreen(lecturer: lect, initialMessages: List.from(messages))));
                    },
                  ),
                ),
              );
            }).toList(),
          ),
        ),
      ]),
    );
  }
}
