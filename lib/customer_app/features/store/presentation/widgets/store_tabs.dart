import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:new_ecommerce_app/customer_app/features/store/presentation/screens/bundles/bundles.dart';
import 'package:new_ecommerce_app/shared/constants/app_colors.dart';
import 'package:new_ecommerce_app/shared/constants/app_spacing.dart';

import 'store_category_sheet.dart';

class StoreTabs extends StatelessWidget {
  const StoreTabs({super.key});

  @override
  Widget build(BuildContext context) {
    final tabs = [
      (Iconsax.grid_1, "All"),
      (Iconsax.category, "Categories"),
      (Iconsax.box, "Bundles"),
    ];

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: AppSpacing.brLg,
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Row(
        children: List.generate(tabs.length, (index) {
          final selected = index == 0;
          final tab = tabs[index];
          return Expanded(
            child: Padding(
              padding: EdgeInsets.only(
                left: index == 0 ? 0 : 2,
                right: index == tabs.length - 1 ? 0 : 2,
              ),
              child: Material(
                color: selected ? AppColors.primary : Colors.transparent,
                borderRadius: AppSpacing.brMd,
                child: InkWell(
                  borderRadius: AppSpacing.brMd,
                  onTap: () {
                    if (index == 1) {
                      StoreCategorySheet.show(context);
                    } else if (index == 2) {
                      Get.to(() => const BundlesScreen());
                    }
                  },
                  child: SizedBox(
                    height: 48,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          tab.$1,
                          size: 17,
                          color: selected ? Colors.white : Colors.grey.shade700,
                        ),
                        const SizedBox(width: 6),
                        Flexible(
                          child: Text(
                            tab.$2,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              color: selected
                                  ? Colors.white
                                  : Colors.grey.shade700,
                              fontWeight: FontWeight.w700,
                              fontSize: 12,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          );
        }),
      ),
    );
  }
}
