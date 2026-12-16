class Quote {
  const Quote({
    required this.id,
    required this.content,
    required this.author,
    this.tags = const [],
  });

  final String id;
  final String content;
  final String author;
  final List<String> tags;

  factory Quote.fromDummyJson(Map<String, dynamic> json) {
    return Quote(
      id: '${json['id']}',
      content: json['quote'] as String,
      author: json['author'] as String,
    );
  }

  Map<String, dynamic> toMap() => {
        'id': id,
        'content': content,
        'author': author,
        'tags': tags.join(','),
      };

  factory Quote.fromMap(Map<String, dynamic> map) {
    final raw = (map['tags'] as String?) ?? '';
    return Quote(
      id: map['id'] as String,
      content: map['content'] as String,
      author: map['author'] as String,
      tags: raw.isEmpty ? const [] : raw.split(','),
    );
  }
}
