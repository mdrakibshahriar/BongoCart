import 'package:bongocart/core/utils/custom_text_box.dart';
import 'package:bongocart/core/utils/image_viewer.dart';
import 'package:bongocart/core/utils/show_snackbar.dart';
import 'package:bongocart/feature/auth/presentation/bloc/auth_bloc.dart';
import 'package:bongocart/feature/cart/presentation/bloc/cart_bloc.dart';
import 'package:bongocart/feature/order/data/models/cart_model.dart';
import 'package:bongocart/feature/order/data/models/user_model.dart';
import 'package:bongocart/feature/order/presentation/bloc/order_bloc.dart';
import 'package:bongocart/feature/product/domain/entities/product_entity.dart';
import 'package:bongocart/feature/product/presentation/widgets/custom_button.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ProductDetailsPage extends StatefulWidget {
  static route(ProductEntity product) => MaterialPageRoute(
    builder: (context) => ProductDetailsPage(product: product),
  );
  final ProductEntity product;
  const ProductDetailsPage({super.key, required this.product});

  @override
  State<ProductDetailsPage> createState() => _ProductDetailsPageState();
}

class _ProductDetailsPageState extends State<ProductDetailsPage> {
  final TextEditingController reviewController = .new();

  @override
  void dispose() {
    reviewController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final product = widget.product;
    final colorScheme = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(title: Text(widget.product.productName)),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 15.w),
          child: Column(
            children: [
              Stack(
                children: [
                  Container(
                    height: 500,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      color: colorScheme.primary,
                    ),
                    child: ImageViewer(imageUrl: product.imageUrl),
                  ),
                  Padding(
                    padding: EdgeInsetsGeometry.only(
                      left: 10.h,
                      right: 10.h,
                      top: 15.w,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,

                      children: [
                        CustomTextBox(
                          preText: "SAVE",
                          postText: product.oldPrice != null
                              ? (product.oldPrice! - product.price)
                                    .toStringAsFixed(2)
                              : 0.toString(),
                          boxColor: colorScheme.secondary,
                          fontColor: colorScheme.onSecondary,
                          fw: FontWeight.w800,
                        ),
                        CustomTextBox(
                          icon: Icons.shield_outlined,
                          boxColor: colorScheme.primary,
                          postText: "${product.availableQuantity} in Stock",
                          fontColor: colorScheme.onPrimary,
                          fw: FontWeight.bold,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(height: 5.h),
              CustomTextBox(
                preText: product.brand,
                postText: "• ${product.category}",

                fontColor: colorScheme.onSurface,
                fontSize: 16.sp,
              ),
              CustomTextBox(preText: product.productName, fontSize: 20.sp),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,

                children: [
                  Row(
                    children: [
                      CustomTextBox(
                        preText: "\$${product.price}",

                        fontSize: 20.sp,
                        fw: FontWeight.bold,
                      ),
                      CustomTextBox(
                        preText: "\$${product.oldPrice ?? 0}",

                        fontSize: 14.sp,
                        fontColor: colorScheme.primary.withAlpha(100),
                        textDecoration: TextDecoration.lineThrough,
                      ),
                    ],
                  ),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    spacing: 0,
                    children: [
                      CustomTextBox(
                        icon: Icons.star,
                        preText: product.averageRating.toString(),
                        fontColor: Colors.yellow.shade800,
                        fw: FontWeight(800),
                      ),
                      CustomTextBox(
                        preText: "(${product.ratingsQuantity})",
                        fontColor: colorScheme.primary.withAlpha(150),
                      ),
                    ],
                  ),
                ],
              ),
              Container(
                padding: EdgeInsets.all(10.r),
                decoration: BoxDecoration(
                  color: colorScheme.primaryContainer,
                  borderRadius: BorderRadius.circular(10.r),
                  border: Border.all(width: 0.5),
                ),
                child: Text(product.description),
              ),
              SizedBox(height: 10.h),
              Row(
                children: [
                  Expanded(
                    child: CustomButton(
                      onTap: () {
                        context.read<CartBloc>().add(
                          AddToCartEvent(product: product),
                        );
                        showSnackbar('${product.productName} added to cart');
                      },
                      buttonText: "Add to Cart",
                      buttonColor: colorScheme.primary,
                      textColor: colorScheme.onPrimary,
                    ),
                  ),
                  SizedBox(width: 10.w),
                  Expanded(
                    child: CustomButton(
                      onTap: () {
                        final authState = context.read<AuthBloc>().state;
                        if (authState is! Authenticated) {
                          showSnackbar('Please sign in before checkout');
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
                            cartItems: [
                              CartModel(
                                id: product.id,
                                productName: product.productName,
                                imageUrl: product.imageUrl,
                                price: product.price,
                                sales: product.sales,
                                availableQuantity: product.availableQuantity,
                                quantity: 1,
                              ),
                            ],
                          ),
                        );
                      },
                      buttonText: "Buy Now",
                      buttonColor: colorScheme.secondary,
                      textColor: colorScheme.onSecondary,
                    ),
                  ),
                ],
              ),
              Divider(height: 20.h),
              CustomTextBox(preText: "CUSTOMER REVIEWS", postText: "(1)"),
              Container(
                padding: EdgeInsets.all(10.r),
                decoration: BoxDecoration(
                  color: colorScheme.primaryContainer,
                  borderRadius: BorderRadius.circular(10.r),
                  border: Border.all(width: 0.5),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        CustomTextBox(preText: "Rate product:"),
                        CustomTextBox(preText: "⭐⭐⭐⭐⭐"),
                      ],
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        SizedBox(
                          width: 260.w,
                          child: TextFormField(
                            controller: reviewController,
                            decoration: InputDecoration().copyWith(
                              contentPadding: EdgeInsets.all(1),
                              constraints: BoxConstraints(maxHeight: 25.h),
                              hintText: "Share your  verified experience...",
                              hintStyle: TextStyle(fontSize: 14),
                              border: InputBorder.none,
                              errorBorder: OutlineInputBorder(
                                borderSide: BorderSide(width: 0.1),
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderSide: BorderSide(width: 0.1),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderSide: BorderSide(width: 0.1),
                              ),
                            ),
                            validator: (value) {
                              if (value!.isEmpty) {
                                return "reviews is missing!";
                              }
                              return null;
                            },
                          ),
                        ),
                        GestureDetector(
                          child: Container(
                            height: 28.h,
                            padding: EdgeInsets.all(8.r),
                            decoration: BoxDecoration(
                              color: colorScheme.primary,
                              borderRadius: BorderRadius.circular(8.r),
                            ),
                            child: Center(
                              child: Icon(
                                Icons.send_outlined,
                                size: 16.r,
                                color: colorScheme.onPrimary,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(height: 10.h),
              Container(
                padding: EdgeInsets.all(10.r),
                decoration: BoxDecoration(
                  color: colorScheme.primaryContainer,
                  borderRadius: BorderRadius.circular(10.r),
                  border: Border.all(width: 0.5),
                ),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        CustomTextBox(preText: "Alex Mercer"),
                        CustomTextBox(preText: "⭐⭐⭐⭐⭐"),
                      ],
                    ),
                    Text(
                      "Sublime acoustics and unmatched noise reduction during flights. Battery easily surpassed 30 hours",
                    ),
                  ],
                ),
              ),
              Divider(height: 20.h),
              CustomTextBox(postText: "RELATED PRODUCTS", fw: FontWeight(800)),
            ],
          ),
        ),
      ),
    );
  }
}
