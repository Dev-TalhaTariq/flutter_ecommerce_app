import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../core/theme/admin_colors.dart';
import '../controller/admin_chat_controller.dart';
import '../widgets/chat/conversation.dart';
import '../widgets/chat/threads_list.dart';
import '../widgets/menu_sidebar.dart';
import '../widgets/shared/panel_app_bar.dart';

class AdminChatScreen extends StatelessWidget {
  const AdminChatScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AdminColors.background,
      body: Row(
        children: [
          const MenuSidebar(),
          const VerticalDivider(width: 1, color: AdminColors.border),
          Expanded(
            child: Column(
              children: [
                const PanelAppBar(title: 'Support Chats'),
                Expanded(
                  child: GetBuilder<AdminChatController>(
                    init: AdminChatController(),
                    builder: (c) => Row(
                      children: [
                        SizedBox(width: 320, child: ThreadsList(c: c)),
                        const VerticalDivider(
                          width: 1,
                          color: AdminColors.border,
                        ),
                        Expanded(child: Conversation(c: c)),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
