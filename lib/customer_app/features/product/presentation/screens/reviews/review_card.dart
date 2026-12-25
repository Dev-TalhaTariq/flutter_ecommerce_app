import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:new_ecommerce_app/shared/constants/app_colors.dart';
import 'package:new_ecommerce_app/shared/constants/app_spacing.dart';
import 'package:new_ecommerce_app/customer_app/features/product/models/review_model.dart';

class ReviewCard extends StatelessWidget {
  final ReviewModel review;
  const ReviewCard({super.key, required this.review});

  String _formatDate(DateTime d) {
    const months = [
      'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
    ];
    return "${d.day} ${months[d.month - 1]}, ${d.year}";
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: AppSpacing.md),
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: AppColors.surface(context),
        borderRadius: AppSpacing.brLg,
        border: Border.all(color: AppColors.border(context)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              _avatar(context),
              const SizedBox(width: AppSpacing.sm),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(review.userName,
                        style: Theme.of(context)
                            .textTheme
                            .titleSmall
                            ?.copyWith(fontWeight: FontWeight.bold)),
                    Text(_formatDate(review.createdAt),
                        style: Theme.of(context)
                            .textTheme
                            .bodySmall
                            ?.copyWith(
                            color: AppColors.textMuted(context))),
                  ],
                ),
              ),
              Row(
                children: List.generate(5, (i) {
                  return Icon(
                    i < review.rating
                        ? Icons.star_rounded
                        : Icons.star_outline_rounded,
                    size: 16,
                    color: AppColors.warning,
                  );
                }),
              ),
            ],
          ),
          if (review.comment.isNotEmpty) ...[
            const SizedBox(height: AppSpacing.sm),
            Text(review.comment,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: AppColors.textSecondary(context), height: 1.5)),
          ],
        ],
      ),
    );
  }

  Widget _avatar(BuildContext context) {
    if (review.userPic.isEmpty) {
      return CircleAvatar(
        radius: 20,
        backgroundColor: AppColors.primarySoft,
        child: Icon(Iconsax.user,
            color: AppColors.primary, size: 18),
      );
    }
    return CircleAvatar(
      radius: 20,
      backgroundColor: AppColors.surfaceAlt(context),
      child: ClipOval(
        child: CachedNetworkImage(
          imageUrl: review.userPic,
          width: 40,
          height: 40,
          fit: BoxFit.cover,
          errorWidget: (_, _, _) =>
              Icon(Iconsax.user, color: AppColors.primary, size: 18),
        ),
      ),
    );
  }
}