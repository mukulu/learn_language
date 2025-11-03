import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';
import '../models/lesson.dart';

/// Shows a single conversation with audio, image, script and vocabulary.
class ConversationScreen extends StatefulWidget {
  final Conversation conversation;
  const ConversationScreen({super.key, required this.conversation});

  @override
  State<ConversationScreen> createState() => _ConversationScreenState();
}

class _ConversationScreenState extends State<ConversationScreen> {
  final AudioPlayer _audioPlayer = AudioPlayer();
  bool _isPlaying = false;
  Duration _duration = Duration.zero;
  Duration _position = Duration.zero;

  @override
  void initState() {
    super.initState();
    _setupAudio();
  }

  Future<void> _setupAudio() async {
    // Preload the asset audio.  If the file does not exist, errors are
    // swallowed silently; the user can still read the dialogue.
    try {
      await _audioPlayer.setSource(AssetSource(widget.conversation.audio.replaceFirst('assets/audio/', '')));
      _audioPlayer.onDurationChanged.listen((d) {
        setState(() => _duration = d);
      });
      _audioPlayer.onPositionChanged.listen((p) {
        setState(() => _position = p);
      });
      _audioPlayer.onPlayerComplete.listen((event) {
        setState(() {
          _isPlaying = false;
          _position = Duration.zero;
        });
      });
    } catch (_) {
      // ignore errors loading missing audio
    }
  }

  Future<void> _togglePlayback() async {
    if (_isPlaying) {
      await _audioPlayer.pause();
    } else {
      await _audioPlayer.resume();
    }
    setState(() {
      _isPlaying = !_isPlaying;
    });
  }

  @override
  void dispose() {
    _audioPlayer.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final conv = widget.conversation;
    return Scaffold(
      appBar: AppBar(
        title: Text(conv.title),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Illustration
            Card(
              child: Image.asset(
                conv.image,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(height: 16),
            // Audio controls
            Row(
              children: [
                IconButton(
                  icon: Icon(_isPlaying ? Icons.pause_circle_filled : Icons.play_circle_fill),
                  iconSize: 48,
                  onPressed: _togglePlayback,
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Slider(
                        min: 0,
                        max: _duration.inMilliseconds.toDouble().clamp(0.0, double.infinity),
                        value: _position.inMilliseconds.toDouble().clamp(0.0, _duration.inMilliseconds.toDouble()),
                        onChanged: (value) async {
                          final newPosition = Duration(milliseconds: value.toInt());
                          await _audioPlayer.seek(newPosition);
                        },
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(_formatDuration(_position)),
                          Text(_formatDuration(_duration)),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            // Dialogue lines
            ...conv.lines.map((line) => Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        line.furigana,
                        style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        line.english,
                        style: const TextStyle(fontSize: 16, fontStyle: FontStyle.italic, color: Colors.black87),
                      ),
                    ],
                  ),
                )),
            const SizedBox(height: 24),
            // Vocabulary section
            ExpansionTile(
              initiallyExpanded: true,
              title: const Text('Vocabulary'),
              children: conv.vocabulary
                  .map((v) => ListTile(
                        title: Text(v.word),
                        subtitle: Text(v.meaning),
                      ))
                  .toList(),
            ),
          ],
        ),
      ),
    );
  }

  String _formatDuration(Duration d) {
    final minutes = d.inMinutes.toString().padLeft(2, '0');
    final seconds = (d.inSeconds % 60).toString().padLeft(2, '0');
    return '$minutes:$seconds';
  }
}