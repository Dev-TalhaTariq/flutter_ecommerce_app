import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../shared/constants/app_spacing.dart';
import '../../core/theme/admin_colors.dart';
import '../../auth/admin_role.dart';
import '../../auth/controllers/admin_auth_controller.dart';
import '../../controller/product/edit_product_controller.dart';
import '../../controller/product/manage_products_controller.dart';
import '../../screens/product/product_form_screen.dart';
import '../confirm_dialog.dart';
import '../shared/app_button.dart';

class ProductCard extends StatelessWidget {
  const ProductCard({
    super.key,
    required this.id,
    required this.data,
    required this.c,
  });

  final String id;
  final Map<String, dynamic> data;
  final ManageProductsController c;

  @override
  Widget build(BuildContext context) {
    final auth = AdminAuthController.instance;
    final canEdit = auth.can(Permission.editProducts);
    final featured = data['isFeatured'] == true;
    final images = data['images'];
    final image = images is List && images.isNotEmpty ? '${images.first}' : '';

    return Card(
      color: AdminColors.surface,
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Row(
          children: [
            SizedBox.square(
              dimension: 80,
              child: image.isEmpty
                  ? const Icon(Icons.image)
                  : Image.network(
                image,
                fit: BoxFit.cover,
                errorBuilder: (_, _, _) => const Icon(Icons.broken_image),
              ),
            ),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '${data['title'] ?? 'NO TITLE'}'.toUpperCase(),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  Text('${data['category'] ?? 'General'}'),
                ],
              ),
            ),
            if (canEdit) ...[
              IconButton(
                tooltip: 'Featured',
                icon: Icon(
                  featured ? Icons.star_rounded : Icons.star_outline_rounded,
                  color: AdminColors.warning,
                ),
                onPressed: () => c.toggleFeatured(id, featured),
              ),
              AppButton.outline(
                label: 'Edit',
                onPressed: () => Get.to(
                      () => ProductFormScreen(
                    controller: Get.put(
                      EditProductController(
                        id,
                        bundleMode: data['isBundle'] == true,
                      ),
                      tag: id,
                    ),
                  ),
                ),
              ),
            ],
            if (auth.can(Permission.deleteProducts))
              IconButton(
                tooltip: 'Delete',
                icon: const Icon(Icons.delete_outline, color: AdminColors.danger),
                onPressed: () async {
                  final yes = await confirmAction(
                    context,
                    title: 'Delete product?',
                    message: 'This cannot be undone.',
                  );
                  if (yes) c.deleteProduct(id);
                },
              ),
          ],
        ),
      ),
    );
  }
}
