import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../domain/entities/order.dart' as de;
import '../../domain/repositories/menu_repository.dart';
import '../../injection_container.dart' as di;

class OrderDetailPage extends StatelessWidget {
  final de.OrderEntity order;
  const OrderDetailPage({super.key, required this.order});

  @override
  Widget build(BuildContext context) {
    final date = DateFormat('dd MMM yyyy, hh:mm a').format(order.timestamp);
    return Scaffold(
      appBar: AppBar(title: const Text('Order Detail')),
      body: Column(
        children: [
          ListTile(title: Text('Order • ${order.id}'), subtitle: Text(date), trailing: Text('₹${order.total.toStringAsFixed(2)}')),
          const Divider(),
          Expanded(
            child: ListView.separated(
              itemCount: order.items.length,
              separatorBuilder: (_, __) => const Divider(),
              itemBuilder: (ctx, idx) {
                final it = order.items[idx];
                return ListTile(
                  title: Text(it.title),
                  subtitle: Text('${it.quantity} x ₹${it.price.toStringAsFixed(2)}'),
                  trailing: Text('₹${(it.price * it.quantity).toStringAsFixed(2)}'),
                );
              },
            ),
          ),
          const Divider(),
          // My Previous Orders (shows titles only)
          FutureBuilder<List>(
            future: di.sl<MenuRepository>().getOrders(),
            builder: (context, snapshot) {
              if (!snapshot.hasData) return const SizedBox.shrink();
              final all = snapshot.data!;
              final previous = all.where((o) => o.id != order.id).take(3).toList();
              return SizedBox(
                height: previous.isNotEmpty ? 160 : 0,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Padding(padding: EdgeInsets.all(12), child: Text('My Previous Orders', style: TextStyle(fontWeight: FontWeight.bold))),
                    Expanded(
                      child: ListView.separated(
                        scrollDirection: Axis.horizontal,
                        itemCount: previous.length,
                        separatorBuilder: (_, __) => const SizedBox(width: 12),
                        itemBuilder: (ctx, idx) {
                          final o = previous[idx];
                          return Container(
                            width: 260,
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(borderRadius: BorderRadius.circular(8), color: Colors.grey.shade100),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text('Order ${o.id.substring(0,6)}', style: const TextStyle(fontWeight: FontWeight.bold)),
                                const SizedBox(height: 8),
                                Text('${o.items.length} items • ₹${o.total.toStringAsFixed(2)}'),
                                const Spacer(),
                                Text(DateFormat('dd MMM yyyy').format(o.timestamp), style: const TextStyle(fontSize: 12, color: Colors.grey)),
                              ],
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              );
            },
          )
        ],
      ),
    );
  }
}
