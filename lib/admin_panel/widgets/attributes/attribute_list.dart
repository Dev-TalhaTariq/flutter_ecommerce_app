import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import '../../../shared/core/firebase/app_firebase.dart';
import '../../controller/product/attributes_controller.dart';
import '../confirm_dialog.dart';
import './edit_attribute_dialog.dart';

class AttributeList extends StatefulWidget {
  const AttributeList({
    super.key,
    required this.c,
    required this.collection,
    required this.field,
  });

  final AttributeController c;
  final String collection;
  final String field;

  @override
  State<AttributeList> createState() => _AttributeListState();
}

class _AttributeListState extends State<AttributeList> {
  late final _stream = AppFirebase.db.collection(widget.collection).snapshots();

  @override
  Widget build(BuildContext context) {
    return StreamBuilder(
      stream: _stream,
      builder: (context, snapshot) {
        if (snapshot.hasError) return const Text('Could not load.');
        final docs = snapshot.data?.docs ?? [];
        return ListView(
          children: [
            for (final doc in docs)
              _tile(
                doc.reference,
                '${doc.data()[widget.field] ?? ''}',
                '${doc.data()['image'] ?? ''}',
              ),
          ],
        );
      },
    );
  }

  Widget _tile(DocumentReference ref, String name, String image) {
    final isCategory = widget.collection == 'categories';
    return Material(
      type: MaterialType.transparency,
      child: ListTile(
        dense: true,
        leading: isCategory && image.isNotEmpty
            ? CircleAvatar(backgroundImage: NetworkImage(image), radius: 15)
            : null,
        title: Text(name),
        trailing: Wrap(
          children: [
            IconButton(
              icon: const Icon(Iconsax.edit_2, size: 16),
              onPressed: () => showDialog<void>(
                context: context,
                builder: (_) => EditAttributeDialog(
                  c: widget.c,
                  docId: ref.id,
                  name: name,
                  image: image,
                  collection: widget.collection,
                  field: widget.field,
                ),
              ),
            ),
            IconButton(
              icon: const Icon(Iconsax.trash, size: 16),
              onPressed: () => _delete(ref, name),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _delete(DocumentReference ref, String name) async {
    final yes = await confirmAction(
      context,
      title: 'Delete "$name"?',
      message: 'Products that use it will not be updated.',
    );
    if (!yes) return;
    try {
      await ref.delete();
    } on FirebaseException {
      Get.snackbar('Error', 'Could not delete.');
    }
  }
}
