import 'package:cloud_firestore/cloud_firestore.dart';

import '../../shared/constants/firestore_keys.dart';

class ChatThreadSummary {
  final String userId;
  final String lastMessage;
  final bool lastFromSupport;

  const ChatThreadSummary({
    required this.userId,
    required this.lastMessage,
    required this.lastFromSupport,
  });

  String get title =>
      'User ${userId.length > 6 ? userId.substring(0, 6) : userId}';

  factory ChatThreadSummary.fromSnapshot(
      DocumentSnapshot<Map<String, dynamic>> doc,
      ) {
    final data = doc.data() ?? const <String, dynamic>{};
    return ChatThreadSummary(
      userId: doc.id,
      lastMessage: (data[FirestoreKeys.lastMessage] ?? '').toString(),
      lastFromSupport: data[FirestoreKeys.lastFromSupport] == true,
    );
  }
}
