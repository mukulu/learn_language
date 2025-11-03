import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'models/lesson.dart';
import 'screens/lesson_detail_screen.dart';
import 'screens/help_screen.dart';

void main() {
  runApp(const JapaneseLearningApp());
}

class JapaneseLearningApp extends StatelessWidget {
  const JapaneseLearningApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Japanese Role‑Play Learning',
      theme: ThemeData(
        primarySwatch: Colors.indigo,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      home: const LessonListScreen(),
      routes: {
        HelpScreen.routeName: (context) => const HelpScreen(),
      },
    );
  }
}

/// Displays the list of lessons loaded from the JSON asset.
class LessonListScreen extends StatefulWidget {
  const LessonListScreen({super.key});

  @override
  State<LessonListScreen> createState() => _LessonListScreenState();
}

class _LessonListScreenState extends State<LessonListScreen> {
  late Future<LessonsData> _lessonsFuture;

  @override
  void initState() {
    super.initState();
    _lessonsFuture = _loadLessons();
  }

  Future<LessonsData> _loadLessons() async {
    final jsonString = await rootBundle.loadString('assets/data/lessons_data.json');
    return LessonsData.loadFromAsset(jsonString);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Japanese Role‑Play Learning'),
        actions: [
          IconButton(
            icon: const Icon(Icons.help_outline),
            onPressed: () {
              Navigator.pushNamed(context, HelpScreen.routeName);
            },
          ),
        ],
      ),
      body: FutureBuilder<LessonsData>(
        future: _lessonsFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text('Failed to load lessons: ${snapshot.error}'));
          } else if (!snapshot.hasData || snapshot.data!.lessons.isEmpty) {
            return const Center(child: Text('No lessons available.'));
          }
          final lessons = snapshot.data!.lessons;
          return ListView.builder(
            itemCount: lessons.length,
            itemBuilder: (context, index) {
              final lesson = lessons[index];
              return ListTile(
                title: Text(lesson.title),
                leading: CircleAvatar(child: Text('${index + 1}')),
                trailing: const Icon(Icons.chevron_right),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => LessonDetailScreen(lesson: lesson),
                    ),
                  );
                },
              );
            },
          );
        },
      ),
    );
  }
}