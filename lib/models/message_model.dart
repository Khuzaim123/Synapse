class Message {
  final String id;
  final String content;
  final bool isUser;
  final DateTime timestamp;
  final int? tokenCount;

  const Message({
    required this.id,
    required this.content,
    required this.isUser,
    required this.timestamp,
    this.tokenCount,
  });

  Map<String, dynamic> toMap() => {
        'id': id,
        'content': content,
        'isUser': isUser,
        'timestamp': timestamp.toIso8601String(),
        'tokenCount': tokenCount,
      };

  factory Message.fromMap(Map<String, dynamic> m) => Message(
        id: m['id'] as String,
        content: m['content'] as String,
        isUser: m['isUser'] as bool,
        timestamp: DateTime.parse(m['timestamp'] as String),
        tokenCount: m['tokenCount'] as int?,
      );
}