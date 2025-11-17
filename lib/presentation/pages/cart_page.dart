import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../blocs/cart/cart_bloc.dart';
import '../blocs/cart/cart_state.dart';
import '../blocs/cart/cart_event.dart';
import 'order_history_page.dart';

class CartPage extends StatelessWidget {
  final CartBloc cartBloc;
  const CartPage({super.key, required this.cartBloc});

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: cartBloc,
      child: Scaffold(
        appBar: AppBar(title: const Text('Cart')),
        body: BlocConsumer<CartBloc, CartState>(
          listener: (context, state) {
            if (state is OrderPlaced) {
              ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Order placed successfully')));
              // navigate to order history
              Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (_) => const OrderHistoryPage()));
            }
          },
          builder: (context, state) {
            if (state is CartEmpty) {
              return const Center(child: Text('Your cart is empty'));
            } else if (state is CartUpdated) {
              return Column(
                children: [
                  Expanded(
                    child: ListView.separated(
                      itemCount: state.items.length,
                      separatorBuilder: (_, __) => const Divider(),
                      itemBuilder: (ctx, idx) {
                        final ci = state.items[idx];
                        return ListTile(
                          leading: Image.asset(ci.item.image, width: 48, height: 48, fit: BoxFit.cover),
                          title: Text(ci.item.title),
                          subtitle: Text('₹${ci.item.price.toStringAsFixed(2)}'),
                          trailing: Row(mainAxisSize: MainAxisSize.min, children: [
                            IconButton(onPressed: () => context.read<CartBloc>().add(ChangeItemQuantity(ci.item.id, ci.quantity - 1)), icon: const Icon(Icons.remove)),
                            Text('${ci.quantity}'),
                            IconButton(onPressed: () => context.read<CartBloc>().add(ChangeItemQuantity(ci.item.id, ci.quantity + 1)), icon: const Icon(Icons.add)),
                          ]),
                        );
                      },
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      children: [
                        Expanded(child: Text('Total: ₹${state.total.toStringAsFixed(2)}', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold))),
                        ElevatedButton(
                          onPressed: () => context.read<CartBloc>().add(PlaceOrderEvent()),
                          child: const Text('Place Order'),
                        ),
                      ],
                    ),
                  )
                ],
              );
            } else if (state is OrderPlacing) {
              return const Center(child: CircularProgressIndicator());
            } else {
              return const SizedBox.shrink();
            }
          },
        ),
      ),
    );
  }
}
