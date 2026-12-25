import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import '../../core/theme/admin_colors.dart';
import '../../controller/admin_chat_controller.dart';
import '../shared/empty_state.dart';

class ThreadsList extends StatelessWidget {
  const ThreadsList({super.key, required this.c});

  final AdminChatController c;

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (c.isLoadingThreads.value) {
        return const Center(child: CircularProgressIndicator());
      }
      final error = c.threadsError.value;
      if (error != null) {
        return Center(
          child: TextButton(
            onPressed: c.listenThreads,
            child: Text('$error Try again'),
          ),
        );
      }
      if (c.threads.isEmpty) {
        return const EmptyState(message: 'No chats yet.', icon: Iconsax.message);
      }
      final activeId = c.activeUserId.value;
      return ListView.builder(
        itemCount: c.threads.length,
        itemBuilder: (context, i) {
          final t = c.threads[i];
          return Material(
            type: MaterialType.transparency,
            child: ListTile(
              selected: t.userId == activeId,
              selectedTileColor: AdminColors.accentSoft,
              leading: const CircleAvatar(
                backgroundColor: AdminColors.accentSoft,
                child: Icon(Iconsax.user, color: AdminColors.accent, size: 18),
              ),
              title: Text(t.title),
              subtitle: Text(
                '${t.lastFromSupport ? 'You: ' : ''}${t.lastMessage}',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              onTap: () => c.openThread(t.userId),
            ),
          );
        },
      );
    });
  }
}
