import 'dart:async';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import '../../../../shared/constants/firestore_keys.dart';
import '../../../../shared/core/firebase/app_firebase.dart';
import '../models/chat_message_model.dart';

class ChatController extends GetxController {
  static ChatController get instance => Get.find();

  static const int _pageSize = 25;

  final FirebaseFirestore _db = AppFirebase.db;
  final FirebaseAuth _auth = AppFirebase.auth;

  final messages = <ChatMessage>[].obs;
  final isLoadingMore = false.obs;
  final hasMore = true.obs;

  StreamSubscription<QuerySnapshot<Map<String, dynamic>>>? _subscription;
  int _limit = _pageSize;

  DocumentReference<Map<String, dynamic>>? get _chatDoc {
    final uid = _auth.currentUser?.uid;
    if (uid == null) return null;
    return _db.collection(FirestoreKeys.supportChats).doc(uid);
  }

  @override
  void onInit() {
    super.onInit();
    _listen();
  }

  @override
  void onClose() {
    _subscription?.cancel();
    super.onClose();
  }

  void _listen() {
    final chat = _chatDoc;
    if (chat == null) return;

    _subscription?.cancel();
    _subscription = chat
        .collection(FirestoreKeys.messages)
        .orderBy(FirestoreKeys.createdAt, descending: true)
        .limit(_limit)
        .snapshots()
        .listen(
      _onSnapshot,
      onError: (Object e) {
        debugPrint("Chat stream failed: $e");
        isLoadingMore.value = false;
      },
    );
  }

  void _onSnapshot(QuerySnapshot<Map<String, dynamic>> snapshot) {
    final received =
    snapshot.docs.map((doc) => ChatMessage.fromSnapshot(doc)).toList();

    final pending = messages
        .where((m) => m.sendState != MessageSendState.sent)
        .where((m) => !received.any((r) => r.text == m.text))
        .toList();

    messages.assignAll([...pending, ...received]);
    hasMore.value = snapshot.docs.length >= _limit;
    isLoadingMore.value = false;
  }

  Future<void> loadMore() async {
    if (isLoadingMore.value || !hasMore.value) return;
    isLoadingMore.value = true;
    _limit += _pageSize;
    _listen();
  }

  Future<void> sendMessage(String text) async {
    final chat = _chatDoc;
    final uid = _auth.currentUser?.uid;
    final trimmed = text.trim();
    if (chat == null || uid == null || trimmed.isEmpty) return;

    final tempId = 'temp_${DateTime.now().microsecondsSinceEpoch}';
    final optimistic = ChatMessage(
      id: tempId,
      text: trimmed,
      isFromSupport: false,
      createdAt: DateTime.now(),
      sendState: MessageSendState.sending,
    );
    messages.insert(0, optimistic);

    try {
      final batch = _db.batch();
      batch.set(
        chat,
        {
          FirestoreKeys.customerId: uid,
          FirestoreKeys.lastMessage: trimmed,
          FirestoreKeys.lastFromSupport: false,
          FirestoreKeys.updatedAt: FieldValue.serverTimestamp(),
        },
        SetOptions(merge: true),
      );
      batch.set(chat.collection(FirestoreKeys.messages).doc(), optimistic.toJson());
      await batch.commit();

      _setSendState(tempId, MessageSendState.sent);
    } catch (e) {
      debugPrint("Send message failed: $e");
      _setSendState(tempId, MessageSendState.failed);
    }
  }

  Future<void> retry(ChatMessage failed) async {
    messages.removeWhere((m) => m.id == failed.id);
    await sendMessage(failed.text);
  }

  void _setSendState(String id, MessageSendState state) {
    final index = messages.indexWhere((m) => m.id == id);
    if (index != -1) {
      messages[index] = messages[index].copyWith(sendState: state);
    }
  }
}