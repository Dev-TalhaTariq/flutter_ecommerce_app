class CustomerEntry {
  CustomerEntry({
    required this.phone,
    required this.fullName,
    this.city = '',
    this.email = '',
    this.isRegistered = false,
    this.userId,
    this.orderCount = 0,
    this.totalSpent = 0,
    this.lastOrder,
  });

  final String phone;
  String fullName;
  String city;
  String email;
  bool isRegistered;
  String? userId;
  int orderCount;
  double totalSpent;
  DateTime? lastOrder;
}

enum CustomerSort { topSpender, mostOrders, recent, nameAZ }