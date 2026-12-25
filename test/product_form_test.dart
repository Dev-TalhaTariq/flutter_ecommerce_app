import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:new_ecommerce_app/admin_panel/controller/product/product_form_controller.dart';
import 'package:new_ecommerce_app/admin_panel/widgets/product/variant_card.dart';
import 'package:new_ecommerce_app/admin_panel/widgets/product/variants_panel.dart';
import 'package:new_ecommerce_app/admin_panel/core/theme/admin_colors.dart';
import 'package:new_ecommerce_app/admin_panel/core/admin_scope.dart';
import 'package:new_ecommerce_app/admin_panel/core/theme/admin_theme.dart';

class _TestProductFormController extends ProductFormController {}

void main() {
  test('publish validation updates for price and old-price constraints', () {
    final controller = _TestProductFormController();
    addTearDown(controller.onClose);

    controller.categoriesList.add('Skincare');
    controller.availableSizes.add('Standard');
    controller.availabilityList.add('In Stock');
    controller.titleCtrl.text = 'Face serum';
    controller.descCtrl.text = 'Daily use serum';
    controller.selectedCategory.value = 'Skincare';
    controller.selectedAvailability.value = 'In Stock';
    controller.addNewSize();
    controller.productSizes[0] = 'Standard';
    controller.variantImageBytes[0] = Uint8List.fromList([1]);
    controller.qtyCtrls[0].text = '1';

    expect(controller.isPublishReady, isFalse);
    controller.priceCtrls[0].text = '500';
    expect(controller.isPublishReady, isTrue);

    controller.isOldPriceEnabled[0] = true;
    controller.oldPriceCtrls[0].text = '500';
    expect(controller.isPublishReady, isFalse);
    controller.oldPriceCtrls[0].text = '700';
    expect(controller.isPublishReady, isTrue);
  });

  testWidgets('variant price changes notify the form validation state', (
    tester,
  ) async {
    var changed = false;
    final priceController = TextEditingController();
    final oldPriceController = TextEditingController();
    final quantityController = TextEditingController();
    addTearDown(priceController.dispose);
    addTearDown(oldPriceController.dispose);
    addTearDown(quantityController.dispose);

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: VariantCard(
            index: 0,
            totalCount: 1,
            sizeOptions: const ['Select Size', 'Standard'],
            selectedSize: 'Standard',
            onSizeChanged: (_) {},
            imageBytes: null,
            imageUrl: null,
            onPickImage: () {},
            priceCtrl: priceController,
            oldPriceCtrl: oldPriceController,
            qtyCtrl: quantityController,
            oldPriceEnabled: false,
            onToggleOldPrice: (_) {},
            onMoveUp: () {},
            onMoveDown: () {},
            onRemove: () {},
            onFormChanged: () => changed = true,
          ),
        ),
      ),
    );

    await tester.enterText(find.byType(TextField).first, '500');

    expect(changed, isTrue);
  });

  testWidgets('discount checkbox updates immediately when toggled', (
    tester,
  ) async {
    final controller = _TestProductFormController();
    addTearDown(controller.onClose);
    controller.addNewSize();

    await tester.pumpWidget(
      GetMaterialApp(
        home: Scaffold(
          body: Obx(
            () => VariantCard(
              index: 0,
              totalCount: controller.productSizes.length,
              sizeOptions: const ['Select Size', 'Standard'],
              selectedSize: controller.productSizes[0],
              onSizeChanged: (_) {},
              imageBytes: controller.variantImageBytes[0],
              imageUrl: controller.variantImageUrls[0],
              onPickImage: () {},
              priceCtrl: controller.priceCtrls[0],
              oldPriceCtrl: controller.oldPriceCtrls[0],
              qtyCtrl: controller.qtyCtrls[0],
              oldPriceEnabled: controller.isOldPriceEnabled[0],
              onToggleOldPrice: (value) => controller.toggleOldPrice(0, value),
              onMoveUp: () {},
              onMoveDown: () {},
              onRemove: () {},
              onFormChanged: controller.onFormChanged,
            ),
          ),
        ),
      ),
    );

    expect(tester.widget<Checkbox>(find.byType(Checkbox)).value, isFalse);
    await tester.tap(find.byType(Checkbox));
    await tester.pump();

    expect(controller.isOldPriceEnabled[0], isTrue);
    expect(tester.widget<Checkbox>(find.byType(Checkbox)).value, isTrue);
  });

  testWidgets('existing variant discount checkbox rebuilds after toggle', (
    tester,
  ) async {
    final controller = _TestProductFormController();
    addTearDown(controller.onClose);
    controller.availableSizes.assignAll(['Select Size', 'Standard']);
    controller.productSizes.assignAll(['Standard']);
    controller.variantImageUrls.assignAll(['']);
    controller.variantImageBytes.assignAll([null]);
    controller.priceCtrls.assignAll([TextEditingController(text: '500')]);
    controller.oldPriceCtrls.assignAll([TextEditingController(text: '700')]);
    controller.qtyCtrls.assignAll([TextEditingController(text: '1')]);
    controller.isOldPriceEnabled.assignAll([false]);

    await tester.pumpWidget(
      GetMaterialApp(
        home: Scaffold(
          body: SizedBox(
            height: 600,
            child: ProductVariantsPanel(controller: controller),
          ),
        ),
      ),
    );

    final checkbox = find.byType(Checkbox);
    expect(tester.widget<Checkbox>(checkbox).value, isFalse);

    final checkboxWidget = tester.widget<Checkbox>(checkbox);
    expect(checkboxWidget.onChanged, isNotNull);
    checkboxWidget.onChanged!(true);
    await tester.pump();

    expect(controller.isOldPriceEnabled[0], isTrue);
    expect(tester.widget<Checkbox>(checkbox).value, isTrue);
  });

  test('admin text selection colors follow the admin accent', () {
    final selectionTheme = AdminTheme.theme.textSelectionTheme;

    expect(selectionTheme.cursorColor, AdminColors.accent);
    expect(selectionTheme.selectionHandleColor, AdminColors.accent);
  });

  testWidgets('admin theme reaches route content', (tester) async {
    await tester.pumpWidget(
      GetMaterialApp(
        builder: (context, child) =>
            AdminScope(child: child ?? const SizedBox.shrink()),
        home: const Scaffold(body: TextField()),
      ),
    );

    final fieldTheme = Theme.of(tester.element(find.byType(TextField)));
    final decorationTheme = fieldTheme.inputDecorationTheme;

    expect(fieldTheme.textSelectionTheme.cursorColor, AdminColors.accent);
    expect(
      fieldTheme.textSelectionTheme.selectionHandleColor,
      AdminColors.accent,
    );
    expect(decorationTheme.enabledBorder, isA<OutlineInputBorder>());
  });
}
