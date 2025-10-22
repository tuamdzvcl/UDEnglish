import 'package:flutter/material.dart';
import '../model/vocabulary.dart';
import 'package:flutter_tts/flutter_tts.dart';

class VocabularyDetailScreen extends StatefulWidget {
  final Vocabulary vocab;

  const VocabularyDetailScreen({super.key, required this.vocab});

  @override
  State<VocabularyDetailScreen> createState() => _VocabularyDetailScreenState();
}

class _VocabularyDetailScreenState extends State<VocabularyDetailScreen> {
  final FlutterTts flutterTts = FlutterTts();

  Future<void> _speak() async {
  try {
    await flutterTts.setLanguage("en-US");
    await flutterTts.setPitch(0.3);
    await flutterTts.setSpeechRate(0.3);
    await flutterTts.awaitSpeakCompletion(true);
    await flutterTts.speak(widget.vocab.word);
  } catch (e) {
    debugPrint("TTS error: $e");
  }
}

  @override
  Widget build(BuildContext context) {
    final vocab = widget.vocab;

    return Scaffold(
      appBar: AppBar(
        title: Text(vocab.word),
        backgroundColor: Colors.blueAccent,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(
                  vocab.word,
                  style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
                ),
                const SizedBox(width: 8),
                IconButton(
                  icon: const Icon(Icons.volume_up, color: Colors.blueAccent, size: 30),
                  onPressed: _speak,
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              vocab.pronunciation,
              style: const TextStyle(fontSize: 20, color: Colors.grey),
            ),
            const SizedBox(height: 16),
            const Text(
              'Nghĩa:',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
            ),
            Text(
              vocab.meaning,
              style: const TextStyle(fontSize: 18),
            ),
            const SizedBox(height: 16),
            const Text(
              'Ví dụ:',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
            ),
            Text(
              vocab.example,
              style: const TextStyle(fontSize: 18, fontStyle: FontStyle.italic),
            ),
          ],
        ),
      ),
    );
  }
}