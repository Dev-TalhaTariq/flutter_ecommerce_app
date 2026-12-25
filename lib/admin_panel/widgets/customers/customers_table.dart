import 'package:flutter/material.dart';
import '../../../shared/constants/app_spacing.dart';
import '../../controller/customers_controller.dart';

class CustomersTable extends StatelessWidget {
  const CustomersTable({super.key, required this.c, required this.list});

  final CustomersController c;
  final List<CustomerEntry> list;

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      itemCount: list.length + 1,
      separatorBuilder: (_, _) => const Divider(height: 1),
      itemBuilder: (context, i) {
        if (i == 0) {
          return _row(const [
            Text('CUSTOMER'),
            Text('PHONE'),
            Text('CITY'),
            Text('ORDERS'),
            Text('TOTAL SPENT'),
          ]);
        }
        final x = list[i - 1];
        final type = x.isRegistered ? 'Registered' : 'Guest';
        return InkWell(
          onTap: () {
            c.selectedCustomer.value = x;
            Scaffold.of(context).openEndDrawer();
          },
          child: _row([
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(x.fullName.isEmpty ? 'No name' : x.fullName),
                Text(
                  x.email.isEmpty ? type : '$type · ${x.email}',
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontSize: 11),
                ),
              ],
            ),
            Text(x.phone.isEmpty ? '-' : x.phone),
            Text(x.city.isEmpty ? '-' : x.city),
            Text('${x.orderCount}'),
            Text('Rs. ${x.totalSpent.toStringAsFixed(0)}'),
          ]),
        );
      },
    );
  }

  Widget _row(List<Widget> cells) {
    const flex = [3, 2, 2, 1, 2];
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.lg,
        vertical: AppSpacing.md,
      ),
      child: Row(
        children: [
          for (var i = 0; i < cells.length; i++)
            Expanded(flex: flex[i], child: cells[i]),
        ],
      ),
    );
  }
}
