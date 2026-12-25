import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../shared/constants/app_colors.dart';
import '../../../shared/constants/app_spacing.dart';

class AppDialogs {
  AppDialogs._();

  static Future<bool> confirm({
    required String title,
    required String message,
    String confirmLabel = "Yes",
    bool danger = false,
  }) async {
    final color = danger ? AppColors.danger : AppColors.primary;

    final result = await Get.dialog<bool>(
      AlertDialog(
        title: Text(title),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Get.back(result: false),
            child: const Text("Cancel"),
          ),
          TextButton(
            onPressed: () => Get.back(result: true),
            child: Text(
              confirmLabel,
              style: TextStyle(color: color, fontWeight: FontWeight.w700),
            ),
          ),
        ],
      ),
    );

    return result ?? false;
  }

  static Future<String?> prompt({
    required String title,
    required String label,
    required String confirmLabel,
    String? message,
    String initialValue = '',
    bool obscure = false,
    bool danger = false,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return Get.dialog<String>(
      _PromptDialog(
        title: title,
        label: label,
        confirmLabel: confirmLabel,
        message: message,
        initialValue: initialValue,
        obscure: obscure,
        danger: danger,
        keyboardType: keyboardType,
      ),
    );
  }
}

class _PromptDialog extends StatefulWidget {
  const _PromptDialog({
    required this.title,
    required this.label,
    required this.confirmLabel,
    required this.message,
    required this.initialValue,
    required this.obscure,
    required this.danger,
    required this.keyboardType,
  });

  final String title;
  final String label;
  final String confirmLabel;
  final String? message;
  final String initialValue;
  final bool obscure;
  final bool danger;
  final TextInputType keyboardType;

  @override
  State<_PromptDialog> createState() => _PromptDialogState();
}

class _PromptDialogState extends State<_PromptDialog> {
  late final TextEditingController _controller =
  TextEditingController(text: widget.initialValue);

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _submit() => Navigator.of(context).pop(_controller.text);

  @override
  Widget build(BuildContext context) {
    final color = widget.danger ? AppColors.danger : AppColors.primary;

    return AlertDialog(
      title: Text(widget.title),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (widget.message != null) ...[
            Text(widget.message!),
            const SizedBox(height: AppSpacing.md),
          ],
          TextField(
            controller: _controller,
            autofocus: true,
            obscureText: widget.obscure,
            keyboardType: widget.keyboardType,
            textInputAction: TextInputAction.done,
            onSubmitted: (_) => _submit(),
            decoration: InputDecoration(labelText: widget.label),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text("Cancel"),
        ),
        TextButton(
          onPressed: _submit,
          child: Text(
            widget.confirmLabel,
            style: TextStyle(color: color, fontWeight: FontWeight.w700),
          ),
        ),
      ],
    );
  }
}