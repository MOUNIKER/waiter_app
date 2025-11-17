import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../injection_container.dart' as di;
import '../../domain/repositories/menu_repository.dart';
import 'order_detail_page.dart';

class OrderHistoryPage extends StatefulWidget {
  const OrderHistoryPage({super.key});

  @override
  State<OrderHistoryPage> createState() => _OrderHistoryPageState();
}

class _OrderHistoryPageState extends State<OrderHistoryPage> {
  late Future<List> _ordersFuture;

  @override
  void initState() {
    super.initState();
    _ordersFuture = di.sl<MenuRepository>().getOrders();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('My Orders')),
      body: FutureBuilder<List>(
        future: _ordersFuture,
        builder: (context, snapshot) {
          if (!snapshot.hasData) return const Center(child: CircularProgressIndicator());
          final orders = snapshot.data!;
          if (orders.isEmpty) return const Center(child: Text('No orders yet'));
          return ListView.separated(
            itemCount: orders.length,
            separatorBuilder: (_, __) => const Divider(),
            itemBuilder: (ctx, idx) {
              final order = orders[idx];
              final date = DateFormat('dd MMM yyyy, hh:mm a').format(order.timestamp);
              final itemCount = order.items.fold<int>(0, (p, e) => p + e.quantity);
              return ListTile(
                title: Text('Order • ${order.id.substring(0, 6)}'),
                subtitle: Text('$itemCount items • $date'),
                trailing: Text('₹${order.total.toStringAsFixed(2)}'),
                onTap: () {
                  Navigator.of(context).push(MaterialPageRoute(builder: (_) => OrderDetailPage(order: order)));
                },
              );
            },
          );
        },
      ),
    );
  }
}
