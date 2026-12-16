class Message {
  final String senderId;
  final String receiverId;
  final String content;
  final bool seen;
  final int timestamp;

  Message({
    required this.senderId,
    required this.receiverId,
    required this.content,
    this.seen = false,
    required this.timestamp,
  });

  Map<String, dynamic> toMap() {
    return {
      'senderId': senderId,
      'receiverId': receiverId,
      'content': content,
      'seen': seen,
      'timestamp': timestamp,
    };
  }

  factory Message.fromMap(Map<String, dynamic> map) {
    // Use null-aware operators and type checks
    return Message(
      senderId: map['senderId'] as String? ?? '',
      receiverId: map['receiverId'] as String? ?? '',
      content: map['content'] as String? ?? '',
      seen: map['seen'] as bool? ?? false,
      timestamp: map['timestamp'] as int? ?? 0,
    );
  }
}
