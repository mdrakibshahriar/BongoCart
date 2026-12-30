import 'package:bongocart/core/common/cubits/cubit/theme_cubit.dart';
import 'package:bongocart/core/theme/theme.dart';
import 'package:bongocart/feature/auth/presentation/bloc/auth_bloc.dart';
import 'package:bongocart/feature/auth/presentation/pages/auth_redirector.dart';
import 'package:bongocart/feature/brand/cubit/brand_cubit.dart';
import 'package:bongocart/feature/cart/presentation/bloc/cart_bloc.dart';
import 'package:bongocart/feature/category/cubit/cate_cubit.dart';
import 'package:bongocart/feature/onboarding/pages/onboarding_page.dart';
import 'package:bongocart/feature/order/presentation/bloc/order_bloc.dart';
import 'package:bongocart/feature/product/presentation/bloc/products_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'injection_container.dart' as di;

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await di.init();
  runApp(const BongoCart());
}

class BongoCart extends StatelessWidget {
  const BongoCart({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => ThemeCubit()),
        BlocProvider(
          create: (context) =>
              di.sl<AuthBloc>()..add(const CheckAuthStatusEvent()),
        ),
        BlocProvider(
          create: (context) => di.sl<ProductsBloc>()..add(FetchProductEvent()),
        ),
        BlocProvider(create: (context) => CartBloc()),
        BlocProvider(create: (context) => di.sl<OrderBloc>()),
        BlocProvider(create: (context) => di.sl<CateCubit>()..fetchCates()),
        BlocProvider(create: (context) => di.sl<BrandCubit>()..fetchBrands()),
      ],

      child: ScreenUtilInit(
        designSize: const Size(360, 690),
        minTextAdapt: true,
        splitScreenMode: true,
        builder: (context, child) {
          return BlocBuilder<ThemeCubit, ThemeState>(
            builder: (context, state) {
              return MaterialApp(
                title: "Bongo Cart",
                debugShowCheckedModeBanner: false,
                theme: AppTheme.lightThemeMode,
                darkTheme: AppTheme.darkThemeMode,
                themeMode: state.themeMode,
                home: const Onboardingpage(),
              );
            },
          );
        },
      ),
    );
  }
}
