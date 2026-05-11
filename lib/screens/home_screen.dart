
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../services/storage_service.dart';
import '../services/database_service.dart';
import '../widgets/book_tile.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  List<String> files = [];

  @override
  void initState() {
    super.initState();
    loadBooks();
  }

  Future<void> loadBooks() async {
    final savedBooks = await DatabaseService.getAudiobooks();

    setState(() {
      files = savedBooks;
    });
  }

  Future<void> pickFiles() async {
    final picked = await StorageService.pickAudioFiles();

    for (final file in picked) {
      await DatabaseService.saveAudiobook(file);
    }

    final savedBooks = await DatabaseService.getAudiobooks();

    setState(() {
      files = savedBooks;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Image.asset(
              'assets/images/app_logo.png',
              width: 35,
            ),
            const SizedBox(width: 10),
            const Text('Audiobooks'),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: pickFiles,
        child: const Icon(Icons.add),
      ),
      body: files.isEmpty
          ? const Center(
              child: Text(
                'No audiobooks added yet',
                style: TextStyle(fontSize: 18),
              ),
            )
          : ListView.builder(
              itemCount: files.length,
              itemBuilder: (context, index) {
                return BookTile(path: files[index]);
              },
            ),
    );
  }
}