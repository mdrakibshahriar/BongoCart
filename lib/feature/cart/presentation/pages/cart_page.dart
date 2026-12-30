import 'package:bongocart/core/utils/custom_text_box.dart';
import 'package:bongocart/core/utils/image_viewer.dart';
import 'package:bongocart/feature/auth/presentation/bloc/auth_bloc.dart';
import 'package:bongocart/feature/cart/presentation/bloc/cart_bloc.dart';
import 'package:bongocart/feature/order/data/models/cart_model.dart';
import 'package:bongocart/feature/order/data/models/user_model.dart';
import 'package:bongocart/feature/order/presentation/bloc/order_bloc.dart';
import 'package:bongocart/feature/order/presentation/pages/payment_page.dart';
import 'package:bongocart/feature/main_screen.dart';
import 'package:bongocart/feature/product/presentation/widgets/custom_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CartPage extends StatefulWidget {
  const CartPage({super.key});

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return BlocListener<OrderBloc, OrderState>(
      listener: (context, orderState) {
        if (orderState is OrderError) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(orderState.message)));
        } else if (orderState is OrderCreated) {
          final response = orderState.orderResponse;
          final paymentUri = Uri.tryParse(response.url);
          if (!response.payment ||
              paymentUri == null ||
              !['http', 'https'].contains(paymentUri.scheme) ||
              !paymentUri.hasScheme ||
              !paymentUri.hasAuthority) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(
                  response.message.isNotEmpty
                      ? response.message
                      : 'Unable to start payment',
                ),
              ),
            );
            return;
          }
          Navigator.push<bool>(
            context,
            PaymentPage.route(paymentUrl: response.url),
          ).then((paid) {
            if (paid == true && context.mounted) {
              context.read<CartBloc>().add(const ClearCartEvent());
              MainScreen.switchToOrders(context);
            }
          });
        }
      },
      child: Scaffold(
        body: SingleChildScrollView(
          child: BlocBuilder<CartBloc, CartState>(
            builder: (context, state) {
              if (state.items.isEmpty) {
                return Center(child: Text("No Items"));
              }
              return Padding(
                padding: EdgeInsets.all(10.r),
                child: Column(
                  children: [
                    CustomTextBox(
                      icon: Icons.shopping_basket_outlined,
                      iconSize: 20.r,
                      preText: " Shopping Bag(${state.items.length})",
                      fontSize: 18.sp,
                    ),
                    state.items.isEmpty
                        ? Center(child: Text("No items"))
                        : ListView.builder(
                            physics: const NeverScrollableScrollPhysics(),
                            shrinkWrap: true,
                            itemCount: state.items.length,
                            itemBuilder: (context, index) {
                              final cartItem = state.items[index];
                              return Card(
                                child: ListTile(
                                  leading: SizedBox(
                                    height: 60.h,
                                    width: 70.w,
                                    child: ClipRRect(
                                      borderRadius: BorderRadius.circular(6.r),
                                      child: ImageViewer(
                                        imageUrl: cartItem.product.imageUrl,
                                      ),
                                    ),
                                  ),
                                  title: Text(cartItem.product.productName),
                                  subtitle: Text(
                                    "\$${cartItem.product.price}",
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  trailing: Container(
                                    height: 24.h,
                                    width: 70.w,
                                    decoration: BoxDecoration(
                                      color: colorScheme.primary,
                                      borderRadius: BorderRadius.circular(5.r),
                                    ),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceEvenly,
                                      children: [
                                        GestureDetector(
                                          onTap: () {
                                            final int newQuantity =
                                                cartItem.quantity - 1;
                                            context.read<CartBloc>().add(
                                              UpdateCartQuantityEvent(
                                                productId: cartItem.product.id,
                                                quantity: newQuantity,
                                              ),
                                            );
                                          },
                                          child: Icon(
                                            Icons.remove,
                                            size: 14.r,
                                            color: colorScheme.onPrimary,
                                          ),
                                        ),
                                        Text(
                                          cartItem.quantity.toString(),
                                          style: TextStyle(
                                            color: colorScheme.onPrimary,
                                            fontSize: 14.sp,
                                            fontWeight: FontWeight(800),
                                          ),
                                        ),
                                        GestureDetector(
                                          onTap: () {
                                            final int newQuantity =
                                                cartItem.quantity + 1;
                                            context.read<CartBloc>().add(
                                              UpdateCartQuantityEvent(
                                                productId: cartItem.product.id,
                                                quantity: newQuantity,
                                              ),
                                            );
                                          },
                                          child: Icon(
                                            Icons.add,
                                            size: 14.r,
                                            color: colorScheme.onPrimary,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              );
                            },
                          ),
                    SizedBox(height: 10.h),
                    Container(
                      height: 80.h,
                      width: double.infinity,
                      padding: EdgeInsets.all(8.r),
                      decoration: BoxDecoration(
                        color: colorScheme.surface,
                        borderRadius: BorderRadius.circular(16.r),
                        border: Border.all(
                          color: colorScheme.onInverseSurface,
                          width: 1,
                        ),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                "Subtotal",
                                style: TextStyle(color: colorScheme.onSurface),
                              ),
                              Text(
                                "\$${state.subtotal.toStringAsFixed(2)}",
                                style: TextStyle(color: colorScheme.onSurface),
                              ),
                            ],
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                "Delivery",
                                style: TextStyle(color: colorScheme.onSurface),
                              ),
                              Text(
                                "\$${state.shippingFee.toStringAsFixed(2)}",
                                style: TextStyle(color: colorScheme.onSurface),
                              ),
                            ],
                          ),
                          Divider(),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                "Total",
                                style: TextStyle(
                                  color: colorScheme.onSurface,
                                  fontSize: 16.sp,
                                  fontWeight: FontWeight(800),
                                ),
                              ),
                              Text(
                                "\$${state.totalAmount.toStringAsFixed(2)}",
                                style: TextStyle(
                                  color: colorScheme.onSurface,
                                  fontSize: 16.sp,
                                  fontWeight: FontWeight(800),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 10.h),
                    CustomButton(
                      onTap: () {
                        if (context.read<OrderBloc>().state is OrderLoading) {
                          return;
                        }

                        final authState = context.read<AuthBloc>().state;
                        if (authState is! Authenticated) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Please sign in before checkout'),
                            ),
                          );
                          return;
                        }

                        final user = authState.user;
                        context.read<OrderBloc>().add(
                          CreateOrderEvent(
                            userData: UserModel(
                              id: user.id,
                              firstName: user.firstName,
                              lastName: user.lastName,
                              email: user.email,
                              phone: user.phone,
                              address: user.address,
                              city: user.city,
                            ),
                            cartItems: state.items.map((item) {
                              final product = item.product;
                              return CartModel(
                                id: product.id,
                                productName: product.productName,
                                imageUrl: product.imageUrl,
                                price: product.price,
                                sales: product.sales,
                                availableQuantity: product.availableQuantity,
                                quantity: item.quantity,
                              );
                            }).toList(),
                          ),
                        );
                      },
                      buttonColor: colorScheme.primary,
                      buttonText: "Proceed to Payment",
                      textColor: colorScheme.onPrimary,
                      buttonWidth: double.infinity,
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
