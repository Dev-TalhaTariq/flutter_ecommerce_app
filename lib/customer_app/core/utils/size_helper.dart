class SizeHelper {
  SizeHelper._();

  static final _sizePattern = RegExp(r'(\d+(?:\.\d+)?)\s*([a-z]*)');

  static const _bigUnits = {
    'kg', 'kgs', 'l', 'ltr', 'ltrs', 'liter', 'liters', 'litre', 'litres',
  };
  static double valueOf(String size) {
    final text = size.toLowerCase().replaceAll(',', '');
    final match = _sizePattern.firstMatch(text);
    if (match == null) return double.infinity;

    final value = double.parse(match.group(1)!);
    return _bigUnits.contains(match.group(2)) ? value * 1000 : value;
  }

  static int smallestIndex(List<String> sizes) {
    var smallest = 0;
    for (var i = 1; i < sizes.length; i++) {
      if (valueOf(sizes[i]) < valueOf(sizes[smallest])) smallest = i;
    }
    return smallest;
  }
}