import 'package:ardualmuearid/core/services/service_locator.dart';
import 'package:ardualmuearid/features/user_features/orders/data/repository/orders_repository.dart';
import 'package:ardualmuearid/features/user_features/orders/presentation/logic/cubit/orders_cubit/orders_cubit.dart';
import 'package:ardualmuearid/features/user_features/orders/presentation/widgets/orders_screen_body.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class OrdersScreen extends StatelessWidget {
  const OrdersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => OrdersCubit(sl<OrdersRepository>()),
      child: const OrderStatusScreenBody(),
    );
  }
}
