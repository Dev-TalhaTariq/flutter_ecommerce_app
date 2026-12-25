import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import '../../../../../../shared/constants/app_colors.dart';
import '../../../../../../shared/constants/app_spacing.dart';
import '../../../controllers/chat_controller.dart';
import './widgets/chat_bubble.dart';

class SupportChatScreen extends StatefulWidget {
  const SupportChatScreen({super.key});

  @override
  State<SupportChatScreen> createState() => _SupportChatScreenState();
}

class _SupportChatScreenState extends State<SupportChatScreen> {
  final _controller = Get.put(ChatController());
  final _input = TextEditingController();
  final _scroll = ScrollController();

  @override
  void initState() {
    super.initState();
    _scroll.addListener(_onScroll);
  }

  void _onScroll() {

    if (_scroll.position.pixels >=
        _scroll.position.maxScrollExtent - 200) {
      _controller.loadMore();
    }
  }

  void _send() {
    final text = _input.text;
    if (text.trim().isEmpty) return;
    _input.clear();
    _controller.sendMessage(text);
  }

  @override
  void dispose() {
    _scroll.removeListener(_onScroll);
    _input.dispose();
    _scroll.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg(context),
      appBar: AppBar(title: const Text("Support")),
      body: Column(
        children: [
          Expanded(
            child: Obx(() {
              final msgs = _controller.messages;
              if (msgs.isEmpty) return _empty(context);

              return ListView.builder(
                controller: _scroll,
                reverse: true,
                padding: const EdgeInsets.all(AppSpacing.lg),
                itemCount: msgs.length + 1,
                itemBuilder: (context, index) {
                  if (index == msgs.length) {
                    return Obx(() => _controller.isLoadingMore.value
                        ? const Padding(
                      padding: EdgeInsets.all(AppSpacing.md),
                      child: Center(
                        child: SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: AppColors.primary),
                        ),
                      ),
                    )
                        : const SizedBox.shrink());
                  }
                  final msg = msgs[index];
                  return ChatBubble(
                    key: ValueKey(msg.id),
                    message: msg,
                    onRetry: () => _controller.retry(msg),
                  );
                },
              );
            }),
          ),
          _inputBar(context),
        ],
      ),
    );
  }

  Widget _empty(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            height: 80,
            width: 80,
            decoration: const BoxDecoration(
              color: AppColors.primarySoft,
              shape: BoxShape.circle,
            ),
            child: const Icon(Iconsax.message_text,
                size: 38, color: AppColors.primary),
          ),
          const SizedBox(height: AppSpacing.md),
          Text("How can we help?",
              style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: AppSpacing.xs),
          Text(
            "Send us a message and we'll get back to you.",
            textAlign: TextAlign.center,
            style: Theme.of(context)
                .textTheme
                .bodyMedium
                ?.copyWith(color: AppColors.textMuted(context)),
          ),
        ],
      ),
    );
  }

  Widget _inputBar(BuildContext context) {
    return Container(
      padding: EdgeInsets.fromLTRB(AppSpacing.md, AppSpacing.sm,
          AppSpacing.md, AppSpacing.sm + MediaQuery.of(context).padding.bottom),
      decoration: BoxDecoration(
        color: AppColors.surface(context),
        border: Border(top: BorderSide(color: AppColors.border(context))),
      ),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: _input,
              minLines: 1,
              maxLines: 4,
              textInputAction: TextInputAction.send,
              onSubmitted: (_) => _send(),
              decoration: const InputDecoration(
                hintText: "Type a message...",
              ),
            ),
          ),
          const SizedBox(width: AppSpacing.sm),
          GestureDetector(
            onTap: _send,
            child: Container(
              height: 48,
              width: 48,
              decoration: const BoxDecoration(
                color: AppColors.primary,
                shape: BoxShape.circle,
              ),
              child: const Icon(Iconsax.send_1,
                  color: AppColors.textOnPrimary, size: 20),
            ),
          ),
        ],
      ),
    );
  }
}