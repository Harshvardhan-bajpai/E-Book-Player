import 'package:flutter/material.dart';
import '../screens/player_screen.dart';

class BookTile extends StatelessWidget {
  final String path;

  const BookTile({
    super.key,
    required this.path,
  });

  @override
  Widget build(BuildContext context) {
    final title = path.split('/').last;

    return ListTile(
      title: Text(title),
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => PlayerScreen(path: path),
          ),
        );
      },
    );
  }
}