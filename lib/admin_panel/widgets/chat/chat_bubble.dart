import 'package:flutter/material.dart';
import '../../../shared/constants/app_spacing.dart';
import '../../../customer_app/features/profile/models/chat_message_model.dart';
import '../../core/theme/admin_colors.dart';

class ChatBubble extends StatelessWidget {
  const ChatBubble({super.key, required this.msg});

  final ChatMessage msg;

  @override
  Widget build(BuildContext context) {
    final mine = msg.isFromSupport;
    return Align(
      alignment: mine ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        constraints: const BoxConstraints(maxWidth: 480),
        margin: const EdgeInsets.only(bottom: AppSpacing.sm),
        padding: const EdgeInsets.all(AppSpacing.md),
        decoration: BoxDecoration(
          color: mine ? AdminColors.accent : AdminColors.surfaceAlt,
          borderRadius: BorderRadius.circular(14),
        ),
        child: Text(
          msg.text,
          style: TextStyle(
            color: mine ? Colors.white : AdminColors.textPrimary,
          ),
        ),
      ),
    );
  }
}
