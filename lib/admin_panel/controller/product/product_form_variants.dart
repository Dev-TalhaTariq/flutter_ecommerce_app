part of 'product_form_controller.dart';

extension ProductVariants on ProductFormController {
  void addNewSize() {
    productSizes.add(ProductFormController.sizePlaceholder);
    variantImageUrls.add('');
    variantImageBytes.add(null);
    priceCtrls.add(TextEditingController());
    oldPriceCtrls.add(TextEditingController());
    qtyCtrls.add(TextEditingController());
    isOldPriceEnabled.add(false);
    onFormChanged();
  }

  void removeSizeVariant(int index) {
    if (index < 0 || index >= productSizes.length) return;
    final old = [priceCtrls[index], oldPriceCtrls[index], qtyCtrls[index]];
    WidgetsBinding.instance.addPostFrameCallback((_) {
      for (final controller in old) {
        controller.dispose();
      }
    });
    productSizes.removeAt(index);
    variantImageUrls.removeAt(index);
    variantImageBytes.removeAt(index);
    priceCtrls.removeAt(index);
    oldPriceCtrls.removeAt(index);
    qtyCtrls.removeAt(index);
    isOldPriceEnabled.removeAt(index);
    onFormChanged();
  }

  void moveUp(int index) {
    if (index > 0) _swap(index, index - 1);
  }

  void moveDown(int index) {
    if (index < productSizes.length - 1) _swap(index, index + 1);
  }

  void _swap(int first, int second) {
    if (first < 0 ||
        second < 0 ||
        first >= productSizes.length ||
        second >= productSizes.length) {
      return;
    }
    _swapIn(productSizes, first, second);
    _swapIn(variantImageUrls, first, second);
    _swapIn(variantImageBytes, first, second);
    _swapIn(priceCtrls, first, second);
    _swapIn(oldPriceCtrls, first, second);
    _swapIn(qtyCtrls, first, second);
    _swapIn(isOldPriceEnabled, first, second);
    onFormChanged();
  }

  void _swapIn<T>(RxList<T> values, int first, int second) {
    final value = values[first];
    values[first] = values[second];
    values[second] = value;
  }

  void toggleOldPrice(int index, bool value) {
    if (index < 0 || index >= isOldPriceEnabled.length) return;
    isOldPriceEnabled[index] = value;
    isOldPriceEnabled.refresh();
    if (!value) oldPriceCtrls[index].clear();
    onFormChanged();
  }
}
