import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_grid_list/responsive_grid_list.dart';
import '../../../shared/constants/app_spacing.dart';
import '../../../shared/core/firebase/app_firebase.dart';
import '../../controller/product/manage_products_controller.dart';
import '../shared/empty_state.dart';
import './product_card.dart';

class ProductGrid extends StatefulWidget {
  const ProductGrid({super.key, required this.c});

  final ManageProductsController c;

  @override
  State<ProductGrid> createState() => _ProductGridState();
}

class _ProductGridState extends State<ProductGrid> {
  final _stream = AppFirebase.db.collection('products').snapshots();

  @override
  Widget build(BuildContext context) {
    return StreamBuilder(
      stream: _stream,
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return const Center(child: Text('Could not load products.'));
        }
        if (!snapshot.hasData) {
          return const Center(child: CircularProgressIndicator());
        }
        final all = snapshot.data!.docs;
        if (all.isEmpty) return const EmptyState(message: 'No products yet.');

        return Obx(() {
          final c = widget.c;
          final isBundle = c.selectedTab.value == 'Bundles';
          final search = c.searchQuery.value.trim().toLowerCase();
          final category = c.selectedCategory.value;
          final onlyFeatured = c.isFeaturedFilter.value;
          final byName = c.sortBy.value == 'name';

          final docs = all.where((doc) {
            final d = doc.data();
            return (d['isBundle'] == true) == isBundle &&
                '${d['title'] ?? ''}'.toLowerCase().contains(search) &&
                (category == 'All' || d['category'] == category) &&
                (!onlyFeatured || d['isFeatured'] == true);
          }).toList();

          docs.sort((a, b) {
            if (byName) {
              return '${a.data()['title'] ?? ''}'.toLowerCase().compareTo(
                '${b.data()['title'] ?? ''}'.toLowerCase(),
              );
            }
            final ta = a.data()['createdAt'];
            final tb = b.data()['createdAt'];
            final oldest = Timestamp(0, 0);
            return (tb is Timestamp ? tb : oldest).compareTo(
              ta is Timestamp ? ta : oldest,
            );
          });

          if (docs.isEmpty) return const EmptyState();
          return ResponsiveGridList(
            horizontalGridMargin: AppSpacing.lg,
            verticalGridMargin: AppSpacing.lg,
            minItemWidth: 400,
            children: [
              for (final doc in docs)
                ProductCard(
                  key: ValueKey(doc.id),
                  id: doc.id,
                  data: doc.data(),
                  c: c,
                ),
            ],
          );
        });
      },
    );
  }
}
