import 'package:cloud_firestore/cloud_firestore.dart';

enum MessageSendState { sending, sent, failed }

class ChatMessage {
  final String id;
  final String text;
  final bool isFromSupport;
  final DateTime createdAt;



  final MessageSendState sendState;

  const ChatMessage({
    required this.id,
    required this.text,
    required this.isFromSupport,
    required this.createdAt,
    this.sendState = MessageSendState.sent,
  });

  factory ChatMessage.fromSnapshot(
      DocumentSnapshot<Map<String, dynamic>> doc) {
    final data = doc.data() ?? {};
    return ChatMessage(
      id: doc.id,
      text: data['text'] ?? '',
      isFromSupport: data['isFromSupport'] ?? false,
      createdAt: data['createdAt'] is Timestamp
          ? (data['createdAt'] as Timestamp).toDate()
          : DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() => {
    'text': text,
    'isFromSupport': isFromSupport,
    'createdAt': FieldValue.serverTimestamp(),
  };

  ChatMessage copyWith({String? id, MessageSendState? sendState}) {
    return ChatMessage(
      id: id ?? this.id,
      text: text,
      isFromSupport: isFromSupport,
      createdAt: createdAt,
      sendState: sendState ?? this.sendState,
    );
  }
}