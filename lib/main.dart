import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:waiter_app/presentation/blocs/menu/menu_event.dart';
import 'package:waiter_app/presentation/blocs/order_history/order_history_bloc.dart';
import 'package:waiter_app/presentation/pages/login_screen.dart';

import 'injection_container.dart' as di;
import 'presentation/blocs/menu/menu_bloc.dart';
import 'presentation/blocs/cart/cart_bloc.dart';
import 'domain/usecases/get_categories.dart';
import 'domain/usecases/get_items_by_category.dart';
import 'domain/usecases/place_order.dart';
import 'data/models/order_model.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Hive.initFlutter();
  Hive.registerAdapter(OrderModelAdapter());
  Hive.registerAdapter(OrderItemModelAdapter());
  await Hive.openBox<OrderModel>('orders');

  await di.init();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) => MenuBloc(
            getCategories: di.sl<GetCategories>(),
            getItemsByCategory: di.sl<GetItemsByCategory>(),
          )..add(LoadMenu()),
        ),
        BlocProvider(
          create: (_) => CartBloc(placeOrderUsecase: di.sl<PlaceOrder>()),
        ),
        BlocProvider(
          create: (_) => OrderHistoryBloc(),
        ),
      ],
      child: MaterialApp(
        title: 'Waiter',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          useMaterial3: true,
          colorSchemeSeed: Colors.deepOrange,
          brightness: Brightness.light,
        ),
        home: const SplashScreen(),
      ),
    );
  }
}

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Future.delayed(const Duration(seconds: 2), () {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (_) => const LoginScreen()),
      );
    });
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/splash.png'), // image 2
            fit: BoxFit.cover,
          ),
        ),
      ),
    );
  }
}
