import 'dart:async';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import '../../shared/constants/firestore_keys.dart';
import '../../customer_app/features/profile/models/chat_message_model.dart';
import '../../shared/core/firebase/app_firebase.dart';
import '../models/chat_thread_summary.dart';

class AdminChatController extends GetxController {
  static const _threadLimit = 50;
  static const _pageSize = 30;

  final FirebaseFirestore _db = AppFirebase.db;

  final threads = <ChatThreadSummary>[].obs;
  final isLoadingThreads = true.obs;
  final threadsError = RxnString();

  final activeUserId = RxnString();
  final messages = <ChatMessage>[].obs;
  final isLoadingMessages = false.obs;
  final messagesError = RxnString();
  final hasOlder = false.obs;

  StreamSubscription? _threadsSub;
  StreamSubscription? _messagesSub;
  int _limit = _pageSize;

  CollectionReference<Map<String, dynamic>> get _chats =>
      _db.collection(FirestoreKeys.supportChats);

  @override
  void onInit() {
    super.onInit();
    listenThreads();
  }

  @override
  void onClose() {
    _threadsSub?.cancel();
    _messagesSub?.cancel();
    super.onClose();
  }

  void listenThreads() {
    isLoadingThreads.value = true;
    threadsError.value = null;
    _threadsSub?.cancel();
    _threadsSub = _chats
        .orderBy(FirestoreKeys.updatedAt, descending: true)
        .limit(_threadLimit)
        .snapshots()
        .listen(
          (snap) {
        threads.assignAll(snap.docs.map(ChatThreadSummary.fromSnapshot));
        isLoadingThreads.value = false;
      },
      onError: (Object e) {
        debugPrint('Chat threads failed: $e');
        threadsError.value = 'Could not load chats.';
        isLoadingThreads.value = false;
      },
    );
  }

  void openThread(String userId) {
    if (activeUserId.value == userId && messagesError.value == null) return;
    activeUserId.value = userId;
    messages.clear();
    hasOlder.value = false;
    isLoadingMessages.value = true;
    _limit = _pageSize;
    _listenMessages(userId);
  }

  void loadOlder() {
    final uid = activeUserId.value;
    if (uid == null) return;
    _limit += _pageSize;
    hasOlder.value = false;
    _listenMessages(uid);
  }

  void _listenMessages(String userId) {
    messagesError.value = null;
    _messagesSub?.cancel();
    _messagesSub = _chats
        .doc(userId)
        .collection(FirestoreKeys.messages)
        .orderBy(FirestoreKeys.createdAt, descending: true)
        .limit(_limit)
        .snapshots()
        .listen(
          (snap) {
        messages.assignAll(snap.docs.map(ChatMessage.fromSnapshot));
        hasOlder.value = snap.docs.length == _limit;
        isLoadingMessages.value = false;
      },
      onError: (Object e) {
        debugPrint('Chat messages failed: $e');
        messagesError.value = 'Could not load messages. Tap the chat again.';
        isLoadingMessages.value = false;
      },
    );
  }

  Future<bool> reply(String userId, String text) async {
    try {
      final chat = _chats.doc(userId);
      final batch = _db.batch();
      batch.set(chat, {
        FirestoreKeys.lastMessage: text,
        FirestoreKeys.lastFromSupport: true,
        FirestoreKeys.updatedAt: FieldValue.serverTimestamp(),
      }, SetOptions(merge: true));
      batch.set(chat.collection(FirestoreKeys.messages).doc(), {
        'text': text,
        'isFromSupport': true,
        FirestoreKeys.createdAt: FieldValue.serverTimestamp(),
      });
      await batch.commit();
      return true;
    } catch (e) {
      debugPrint('Send reply failed: $e');
      Get.snackbar('Error', 'Could not send message.');
      return false;
    }
  }
}
