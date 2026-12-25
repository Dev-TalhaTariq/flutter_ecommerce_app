import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:new_ecommerce_app/admin_panel/widgets/chat/reply_bar.dart';
import '../../../shared/constants/app_spacing.dart';
import '../../controller/admin_chat_controller.dart';
import '../shared/empty_state.dart';
import './chat_bubble.dart';

class Conversation extends StatelessWidget {
  const Conversation({super.key, required this.c});

  final AdminChatController c;

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final userId = c.activeUserId.value;
      if (userId == null) {
        return const EmptyState(
          message: 'Select a chat to view messages.',
          icon: Iconsax.message_text,
        );
      }
      return Column(
        children: [
          Expanded(child: Obx(_messages)),
          ReplyBar(key: ValueKey(userId), onSend: (t) => c.reply(userId, t)),
        ],
      );
    });
  }

  Widget _messages() {
    if (c.isLoadingMessages.value) {
      return const Center(child: CircularProgressIndicator());
    }
    final error = c.messagesError.value;
    if (error != null) return Center(child: Text(error));
    if (c.messages.isEmpty) return const Center(child: Text('No messages yet.'));

    final msgs = c.messages.toList();
    final more = c.hasOlder.value;
    return ListView.builder(
      reverse: true,
      padding: const EdgeInsets.all(AppSpacing.lg),
      itemCount: msgs.length + (more ? 1 : 0),
      itemBuilder: (context, i) => i == msgs.length
          ? TextButton(
        onPressed: c.loadOlder,
        child: const Text('Load older messages'),
      )
          : ChatBubble(msg: msgs[i]),
    );
  }
}
