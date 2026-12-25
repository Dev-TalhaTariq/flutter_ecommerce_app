import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import '../../../../../../../shared/constants/app_colors.dart';
import '../../../../../../../shared/constants/app_spacing.dart';
import '../../../../models/chat_message_model.dart';

class ChatBubble extends StatelessWidget {
  final ChatMessage message;
  final VoidCallback? onRetry;

  const ChatBubble({super.key, required this.message, this.onRetry});

  String _time(DateTime d) {
    final h = d.hour % 12 == 0 ? 12 : d.hour % 12;
    final m = d.minute.toString().padLeft(2, '0');
    final ampm = d.hour < 12 ? 'AM' : 'PM';
    return "$h:$m $ampm";
  }

  @override
  Widget build(BuildContext context) {
    final mine = !message.isFromSupport;
    final failed = message.sendState == MessageSendState.failed;
    final sending = message.sendState == MessageSendState.sending;

    return Align(
      alignment: mine ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        constraints:
        BoxConstraints(maxWidth: MediaQuery.of(context).size.width * 0.75),
        margin: const EdgeInsets.only(bottom: AppSpacing.sm),
        padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.md, vertical: AppSpacing.sm),
        decoration: BoxDecoration(
          color: mine ? AppColors.primary : AppColors.surface(context),
          borderRadius: BorderRadius.only(
            topLeft: const Radius.circular(16),
            topRight: const Radius.circular(16),
            bottomLeft: Radius.circular(mine ? 16 : 4),
            bottomRight: Radius.circular(mine ? 4 : 16),
          ),
          border:
          mine ? null : Border.all(color: AppColors.border(context)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              message.text,
              style: TextStyle(
                color: mine
                    ? AppColors.textOnPrimary
                    : AppColors.textPrimary(context),
                fontSize: 14,
                height: 1.35,
              ),
            ),
            const SizedBox(height: 3),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (failed)
                  GestureDetector(
                    onTap: onRetry,
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Iconsax.refresh,
                            size: 12,
                            color: mine
                                ? AppColors.textOnPrimary
                                : AppColors.danger),
                        const SizedBox(width: 3),
                        Text("Tap to retry",
                            style: TextStyle(
                                fontSize: 10,
                                color: mine
                                    ? AppColors.textOnPrimary
                                    : AppColors.danger)),
                      ],
                    ),
                  )
                else
                  Text(
                    _time(message.createdAt),
                    style: TextStyle(
                      fontSize: 10,
                      color: mine
                          ? AppColors.textOnPrimary.withValues(alpha: 0.8)
                          : AppColors.textMuted(context),
                    ),
                  ),
                if (mine && !failed) ...[
                  const SizedBox(width: 3),
                  Icon(
                    sending ? Iconsax.clock : Iconsax.tick_circle,
                    size: 11,
                    color: AppColors.textOnPrimary.withValues(alpha: 0.8),
                  ),
                ],
              ],
            ),
          ],
        ),
      ),
    );
  }
}