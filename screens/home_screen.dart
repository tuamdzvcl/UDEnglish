import 'package:flutter/material.dart';
import '../model/vocabulary.dart';
import 'vocabulary_detail_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _searchController = TextEditingController();

  final List<Vocabulary> allWords = [
    Vocabulary(
      word: 'apple',
      pronunciation: '/ˈæp.əl/',
      meaning: 'quả táo',
      example: 'I eat an apple every morning.',
    ),
    Vocabulary(
      word: 'book',
      pronunciation: '/bʊk/',
      meaning: 'quyển sách',
      example: 'She is reading a very interesting book.',
    ),
    Vocabulary(
      word: 'car',
      pronunciation: '/kɑːr/',
      meaning: 'xe hơi',
      example: 'My father bought a new car yesterday.',
    ),
    Vocabulary(
      word: 'dog',
      pronunciation: '/dɒɡ/',
      meaning: 'con chó',
      example: 'The dog is barking loudly.',
    ),
  ];

  List<Vocabulary> filteredWords = [];

  @override
  void initState() {
    super.initState();
    filteredWords = allWords;
  }

  void _filterWords(String query) {
    setState(() {
      filteredWords = allWords
          .where(
            (vocab) => vocab.word.toLowerCase().contains(query.toLowerCase()),
          )
          .toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('English Learning App'),
        backgroundColor: Colors.blueAccent,

      ),  
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: 'Tìm kiếm từ vựng...',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onChanged: _filterWords,
            ),
            const SizedBox(height: 16),
            Expanded(
              child: ListView.builder(
                itemCount: filteredWords.length,
                itemBuilder: (context, index) {
                  final vocab = filteredWords[index];
                  return Card(
                    child: ListTile(
                      leading: const Icon(
                        Icons.language,
                        color: Colors.blueAccent,
                      ),
                      title: Text(
                        vocab.word,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      subtitle: Text(vocab.meaning),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) =>
                                VocabularyDetailScreen(vocab: vocab),
                          ),
                        );
                        print('index ${vocab.meaning}');
                      },
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
