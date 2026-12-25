import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:new_ecommerce_app/shared/constants/app_colors.dart';
import 'package:new_ecommerce_app/shared/constants/app_spacing.dart';
import 'package:new_ecommerce_app/customer_app/features/product/controllers/review_controller.dart';
import 'package:new_ecommerce_app/customer_app/features/product/presentation/screens/reviews/review_card.dart';
import 'package:new_ecommerce_app/customer_app/features/product/presentation/screens/reviews/write_review_sheet.dart';

class ProductReviewsScreen extends StatelessWidget {
  final String productId;
  const ProductReviewsScreen({super.key, required this.productId});

  @override
  Widget build(BuildContext context) {

    final c = Get.put(ReviewController(productId), tag: productId);

    return Scaffold(
      appBar: AppBar(title: const Text("Reviews & Ratings")),
      floatingActionButton: Obx(() {
        if (c.hasUserReviewed) return const SizedBox.shrink();
        return FloatingActionButton.extended(
          onPressed: () => _openWriteSheet(context, c),
          backgroundColor: AppColors.primary,
          foregroundColor: AppColors.textOnPrimary,
          icon: const Icon(Iconsax.edit),
          label: const Text("Write Review"),
        );
      }),
      body: Obx(() {
        if (c.isLoading.value && c.reviews.isEmpty) {
          return const Center(
              child: CircularProgressIndicator(color: AppColors.primary));
        }

        return RefreshIndicator(
          color: AppColors.primary,
          onRefresh: c.fetch,
          child: ListView(
            padding: const EdgeInsets.all(AppSpacing.lg),
            children: [
              _summary(context, c),
              const SizedBox(height: AppSpacing.xl),
              if (c.reviews.isEmpty)
                _emptyReviews(context)
              else ...[
                Text("All Reviews (${c.reviews.length})",
                    style: Theme.of(context)
                        .textTheme
                        .titleMedium
                        ?.copyWith(fontWeight: FontWeight.bold)),
                const SizedBox(height: AppSpacing.md),
                ...c.reviews.map((r) => ReviewCard(review: r)),
                const SizedBox(height: 80),
              ],
            ],
          ),
        );
      }),
    );
  }

  void _openWriteSheet(BuildContext context, ReviewController c) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => WriteReviewSheet(controller: c),
    );
  }

  Widget _summary(BuildContext context, ReviewController c) {
    if (c.totalCount.value == 0) return const SizedBox.shrink();
    final dist = c.distribution;
    final total = c.totalCount.value;

    return Container(
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: AppColors.surface(context),
        borderRadius: AppSpacing.brLg,
        border: Border.all(color: AppColors.border(context)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 3,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("${c.avgRating.value}",
                    style: Theme.of(context).textTheme.displaySmall?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: AppColors.textPrimary(context))),
                Row(
                  children: List.generate(5, (i) {
                    return Icon(
                      i < c.avgRating.value.round()
                          ? Icons.star_rounded
                          : Icons.star_outline_rounded,
                      size: 16,
                      color: AppColors.warning,
                    );
                  }),
                ),
                const SizedBox(height: 4),
                Text("$total review${total == 1 ? '' : 's'}",
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: AppColors.textMuted(context))),
              ],
            ),
          ),
          Expanded(
            flex: 7,
            child: Column(
              children: List.generate(5, (i) {
                final star = 5 - i;
                final count = dist[star] ?? 0;
                final value = total == 0 ? 0.0 : count / total;
                return Padding(
                  padding: const EdgeInsets.only(bottom: 4),
                  child: Row(
                    children: [
                      Text("$star",
                          style: TextStyle(
                              color: AppColors.textSecondary(context),
                              fontSize: 12)),
                      const SizedBox(width: 8),
                      Expanded(
                        child: ClipRRect(
                          borderRadius: AppSpacing.brPill,
                          child: LinearProgressIndicator(
                            value: value,
                            minHeight: 8,
                            backgroundColor:
                            AppColors.surfaceAlt(context),
                            valueColor: const AlwaysStoppedAnimation(
                                AppColors.primary),
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      SizedBox(
                        width: 22,
                        child: Text("$count",
                            textAlign: TextAlign.end,
                            style: TextStyle(
                                color: AppColors.textMuted(context),
                                fontSize: 12)),
                      ),
                    ],
                  ),
                );
              }),
            ),
          ),
        ],
      ),
    );
  }

  Widget _emptyReviews(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.xl),
      child: Column(
        children: [
          Icon(Iconsax.message_question,
              size: 56, color: AppColors.textMuted(context)),
          const SizedBox(height: AppSpacing.md),
          Text("No reviews yet",
              style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: AppSpacing.xs),
          Text("Be the first to share your experience.",
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: AppColors.textMuted(context))),
        ],
      ),
    );
  }
}