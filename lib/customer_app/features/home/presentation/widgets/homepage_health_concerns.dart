import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

import '../../../../../shared/constants/app_colors.dart';
import '../../../../../shared/constants/app_spacing.dart';
import '../../models/health_concern_model.dart';
import '../../../store/presentation/screens/category_products_screen.dart';

class HealthConcerns extends StatelessWidget {
  const HealthConcerns({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Shop by concern",
          style: Theme.of(context).textTheme.titleLarge
              ?.copyWith(fontWeight: FontWeight.w800),
        ),
        const SizedBox(height: AppSpacing.xs),
        Text(
          "Explore products selected for your needs",
          style: Theme.of(context).textTheme.bodySmall
              ?.copyWith(color: AppColors.textMuted(context)),
        ),
        const SizedBox(height: AppSpacing.md),
        LayoutBuilder(
          builder: (context, constraints) {
            final columns = constraints.maxWidth >= 700 ? 3 : 2;
            return GridView.builder(
              itemCount: HealthConcernModel.list.length,
              shrinkWrap: true,
              padding: EdgeInsets.zero,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: columns,
                crossAxisSpacing: AppSpacing.sm,
                mainAxisSpacing: AppSpacing.sm,
                mainAxisExtent: 160,
              ),
              itemBuilder: (_, index) {
                final concern = HealthConcernModel.list[index];
                return _ConcernCard(concern: concern);
              },
            );
          },
        ),
        const SizedBox(height: AppSpacing.xl),
      ],
    );
  }
}

class _ConcernCard extends StatelessWidget {
  final HealthConcernModel concern;

  const _ConcernCard({required this.concern});

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;

    return Material(
      color: AppColors.surface(context),
      borderRadius: AppSpacing.brLg,
      child: InkWell(
        borderRadius: AppSpacing.brLg,
        onTap: () => Get.to(
          () => CategoryProductsScreen.forConcern(
            concernName: concern.name,
            categoryName: concern.categoryName,
          ),
        ),
        child: Container(
          padding: const EdgeInsets.all(AppSpacing.sm),
          decoration: BoxDecoration(
            borderRadius: AppSpacing.brLg,
            border: Border.all(color: AppColors.border(context)),
            boxShadow: AppColors.cardShadow(dark),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 88,
                height: 88,
                decoration: BoxDecoration(
                  color: AppColors.primary.withValues(alpha: 0.08),
                  shape: BoxShape.circle,
                ),
                child: ClipOval(
                  child: Image.asset(
                    concern.image,
                    width: 88,
                    height: 88,
                    fit: BoxFit.cover,
                    errorBuilder: (_, _, _) => const Icon(
                      Iconsax.health,
                      color: AppColors.primary,
                      size: 38,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.xs),
              Text(
                concern.name,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyMedium
                    ?.copyWith(fontWeight: FontWeight.w700),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
