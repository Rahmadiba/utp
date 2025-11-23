class Article {
  final String title;
  final String subtitle;
  final String author;
  final String authorImage;
  final String date;
  final int claps;
  final int comments;
  final String thumbnail;
  final bool verified;

  Article({
    required this.title,
    required this.subtitle,
    required this.author,
    required this.authorImage,
    required this.date,
    required this.claps,
    required this.comments,
    required this.thumbnail,
    this.verified = false,
  });
}