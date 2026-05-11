class Audiobook {
  final String title;
  final String path;
  int position;

  Audiobook({
    required this.title,
    required this.path,
    this.position = 0,
  });
}