class ProductSales {
  ProductSales(this.title);

  final String title;
  int units = 0;
  double revenue = 0;

  double get avgPrice => units == 0 ? 0 : revenue / units;
}

enum ReportSort { unitsHigh, revenueHigh, nameAZ }
