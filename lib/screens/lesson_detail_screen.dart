import 'package:flutter/material.dart';
import '../models/lesson.dart';
import 'conversation_screen.dart';

/// Shows all conversations within a particular lesson.
class LessonDetailScreen extends StatelessWidget {
  final Lesson lesson;

  const LessonDetailScreen({super.key, required this.lesson});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(lesson.title),
      ),
      body: ListView.builder(
        itemCount: lesson.conversations.length,
        itemBuilder: (context, index) {
          final conversation = lesson.conversations[index];
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            child: ListTile(
              leading: Image.asset(
                conversation.image,
                width: 56,
                height: 56,
                fit: BoxFit.cover,
              ),
              title: Text(conversation.title),
              subtitle: Text('Conversation ${index + 1}'),
              trailing: const Icon(Icons.chevron_right),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => ConversationScreen(conversation: conversation),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}