import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controller/product/attributes_controller.dart';
import '../product/image_picker_box.dart';

class EditAttributeDialog extends StatefulWidget {
  const EditAttributeDialog({
    super.key,
    required this.c,
    required this.docId,
    required this.name,
    required this.image,
    required this.collection,
    required this.field,
  });

  final AttributeController c;
  final String docId, name, image, collection, field;

  @override
  State<EditAttributeDialog> createState() => _EditAttributeDialogState();
}

class _EditAttributeDialogState extends State<EditAttributeDialog> {
  late final _input = TextEditingController(text: widget.name);

  @override
  void initState() {
    super.initState();
    widget.c.editImageBytes.value = null;
  }

  @override
  void dispose() {
    _input.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    final value = _input.text.trim();
    if (value.isEmpty) return;
    final saved = widget.collection == 'categories'
        ? await widget.c.updateCategory(
      widget.docId,
      widget.name,
      value,
      widget.image,
    )
        : await widget.c.updateAttribute(
      widget.docId,
      widget.collection,
      widget.field,
      value,
    );
    if (saved && mounted) Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Edit'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (widget.collection == 'categories')
            Obx(
                  () => ImagePickerBox(
                bytes: widget.c.editImageBytes.value,
                networkUrl: widget.image.isEmpty ? null : widget.image,
                onPick: widget.c.pickEditImage,
                size: 80,
              ),
            ),
          TextField(controller: _input, onSubmitted: (_) => _save()),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        Obx(
              () => FilledButton(
            onPressed: widget.c.isLoading.value ? null : _save,
            child: const Text('Update'),
          ),
        ),
      ],
    );
  }
}
