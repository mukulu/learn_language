import 'package:flutter/material.dart';

/// Displays instructions and tips for using the app.
class HelpScreen extends StatelessWidget {
  static const routeName = '/help';

  const HelpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Help'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView(
          children: const [
            Text(
              'How to use the Japanese Role‑Play Learning App',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 16),
            Text(
              '• Browse the list of lessons from the home screen.\n'
              '• Tap a lesson to view its model conversations.\n'
              '• Within a conversation you can tap the play button to listen to the audio while reading the dialogue with furigana.\n'
              '• Scroll down to review vocabulary items associated with the conversation.\n'
              '• Use the back button in the app bar to return to the previous screen.',
              style: TextStyle(fontSize: 16),
            ),
            SizedBox(height: 24),
            Text(
              'Replacing the placeholders',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 16),
            Text(
              'This app ships with placeholder audio and images.  To populate it with your own material, update the JSON file located in `assets/data/lessons_data.json` and add your audio files under `assets/audio/` and images under `assets/images/`.  Make sure to declare these assets in `pubspec.yaml` and run `flutter pub get` after adding files.',
              style: TextStyle(fontSize: 16),
            ),
            SizedBox(height: 24),
            Text(
              'Feedback and contribution',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 16),
            Text(
              'The code is organized for easy extension.  Feel free to add new screens, widgets and data models.  If you implement spaced repetition or quiz features, keep them modular in the `widgets/` folder.  Contributions and suggestions are welcome!',
              style: TextStyle(fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }
}