import 'package:bongocart/core/utils/custom_text_box.dart';
import 'package:bongocart/feature/product/presentation/widgets/custom_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:bongocart/feature/auth/presentation/bloc/auth_bloc.dart';
import 'package:bongocart/feature/order/presentation/bloc/order_bloc.dart';
import 'package:intl/intl.dart';

class OrderPage extends StatefulWidget {
  const OrderPage({super.key});

  @override
  State<OrderPage> createState() => _OrderPageState();
}

class _OrderPageState extends State<OrderPage> {
  @override
  void initState() {
    super.initState();
    final authState = context.read<AuthBloc>().state;
    if (authState is Authenticated) {
      context.read<OrderBloc>().add(
        FetchOrdersEvent(email: authState.user.email),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return BlocBuilder<OrderBloc, OrderState>(
      builder: (context, state) {
        if (state is OrdersLoading) {
          return const Center(child: CircularProgressIndicator());
        }
        if (state is OrderError) {
          return Center(
            child: Padding(
              padding: EdgeInsets.all(24.r),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(state.message, textAlign: TextAlign.center),
                  SizedBox(height: 12.h),
                  FilledButton(
                    onPressed: _fetchOrders,
                    child: const Text('Retry'),
                  ),
                ],
              ),
            ),
          );
        }
        if (state is OrdersLoaded) {
          if (state.orders.isEmpty) {
            return Center(
              child: Column(
                children: [
                  Text('No orders yet'),
                  CustomButton(
                    onTap: _fetchOrders,
                    buttonColor: colorScheme.primary,
                    buttonText: "Try again",
                    textColor: colorScheme.onPrimary,
                  ),
                ],
              ),
            );
          }
          return RefreshIndicator(
            onRefresh: () async => _fetchOrders(),
            child: ListView.separated(
              padding: EdgeInsets.all(12.r),
              itemCount: state.orders.length,
              separatorBuilder: (_, _) => const SizedBox(height: 8),
              itemBuilder: (context, index) {
                final order = state.orders[index];
                final status = _orderStatus(order);
                final id = (order['_id'] ?? 'Order').toString();
                final rawAmount = order['totalAmount'];
                final double totalAmount = rawAmount is num
                    ? rawAmount.toDouble()
                    : double.tryParse(rawAmount?.toString() ?? '') ?? 0.0;
                final products = (order['products'] as List?) ?? [];
                return Card(
                  child: Padding(
                    padding: EdgeInsets.all(8.r),
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(id.length > 12 ? id.substring(0, 12) : id),
                            CustomTextBox(
                              boxColor: _statusColor(status),
                              preText: status,
                              fw: FontWeight(600),
                              fontColor: colorScheme.onPrimary,
                            ),
                          ],
                        ),

                        ...products.map((item) {
                          final name = item['productName'] ?? 'Item';
                          final qty = item['quantity'] ?? 1;
                          final price = (item['price'] ?? 0).toDouble();
                          return Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text("$name  x$qty"),
                              Text("${price * qty} TK"),
                            ],
                          );
                        }),
                        Divider(),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(formatOrderDate(order['createdAt'])),
                            CustomTextBox(
                              preText: "Total:",
                              postText: totalAmount.toStringAsFixed(2),
                              fontSize: 12.sp,
                              fw: FontWeight(600),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          );
        }
        return const Center(child: Text('Loading orders...'));
      },
    );
  }

  void _fetchOrders() {
    final authState = context.read<AuthBloc>().state;
    if (authState is Authenticated) {
      context.read<OrderBloc>().add(
        FetchOrdersEvent(email: authState.user.email),
      );
    }
  }

  String _orderStatus(Map<String, dynamic> order) {
    final value = order['deliveryStatus'] ?? 'Pending';
    return value.toString();
  }

  String formatOrderDate(String? isoDateString) {
    if (isoDateString == null || isoDateString.isEmpty) return '';
    final dateTime = DateTime.parse(isoDateString).toLocal();
    return DateFormat('MMM dd, yy - hh:mm a').format(dateTime);
  }

  Color _statusColor(String status) {
    final lower = status.toLowerCase();
    if (lower.contains('delivered') || lower.contains('paid')) {
      return Colors.green;
    }
    if (lower.contains('cancelled') || lower.contains('fail')) {
      return Colors.red;
    }
    return Colors.blue.shade700;
  }
}
