import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:new_ecommerce_app/customer_app/features/home/presentation/widgets/header/homepage_header.dart';
import 'package:new_ecommerce_app/customer_app/features/home/presentation/widgets/homepage_bundles.dart';
import 'package:new_ecommerce_app/customer_app/features/home/presentation/widgets/homepage_featured.dart';
import 'package:new_ecommerce_app/customer_app/features/home/presentation/widgets/homepage_health_concerns.dart';
import 'package:new_ecommerce_app/customer_app/features/home/presentation/widgets/more_from_store.dart';
import '../../../../../shared/constants/app_colors.dart';
import '../../controllers/home_controller.dart';

class Homepage extends StatelessWidget {
  const Homepage({super.key});

  @override
  Widget build(BuildContext context) {
    final home = Get.find<HomeController>();

    return Scaffold(
      backgroundColor: AppColors.bg(context),
      body: SafeArea(
        bottom: false,
        child: RefreshIndicator(
          color: AppColors.primary,
          onRefresh: home.fetchAll,
          child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            child: Column(
              children: [
                const HomePageHeader(),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Column(
                    children: [
                      const SizedBox(height: 20),
                      const HomePageFeatured(),
                      const HomePageBundles(),
                      const MoreFromStore(),
                      const HealthConcerns(),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}