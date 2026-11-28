import 'package:bongocart/core/network/api_client.dart';
import 'package:bongocart/feature/auth/data/datasources/auth_remote_datasource.dart';
import 'package:bongocart/feature/auth/data/repository/auth_repository_impl.dart';
import 'package:bongocart/feature/auth/domain/repository/auth_repository.dart';
import 'package:bongocart/feature/auth/domain/usecases/login_usecase.dart';
import 'package:bongocart/feature/auth/presentation/bloc/auth_bloc.dart';
import 'package:bongocart/feature/brand/brand_repository.dart';
import 'package:bongocart/feature/brand/cubit/brand_cubit.dart';
import 'package:bongocart/feature/category/cate_repository.dart';
import 'package:bongocart/feature/category/cubit/cate_cubit.dart';
import 'package:bongocart/feature/order/data/datasource/order_remote_data_source.dart';
import 'package:bongocart/feature/order/data/repository/order_repository_impl.dart';
import 'package:bongocart/feature/order/domain/repository/order_repository.dart';
import 'package:bongocart/feature/order/domain/usecases/create_order_usecase.dart';
import 'package:bongocart/feature/order/presentation/bloc/order_bloc.dart';
import 'package:bongocart/feature/product/data/datasource/product_remote_datasource.dart';
import 'package:bongocart/feature/product/data/repository/product_repository_impl.dart';
import 'package:bongocart/feature/product/domain/repository/product_repository.dart';
import 'package:bongocart/feature/product/domain/usecases/get_products_usecase.dart';
import 'package:bongocart/feature/product/domain/usecases/search_product_usecase.dart';
import 'package:bongocart/feature/product/presentation/bloc/products_bloc.dart';
import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';

final sl = GetIt.instance;

Future<void> init() async {
  final sharedPreferences = await SharedPreferences.getInstance();
  sl.registerLazySingleton<SharedPreferences>(() => sharedPreferences);
  sl.registerLazySingleton<Dio>(() => Dio());

  //* core
  sl.registerLazySingleton<ApiClient>(
    () => ApiClient(dio: sl(), preference: sl()),
  );

  //* Auth
  sl.registerFactory<AuthBloc>(
    () => AuthBloc(
      loginUseCase: sl(),
      registerUseCase: sl(),
      authRepository: sl(),
    ),
  );
  sl.registerLazySingleton<LoginUseCase>(() => LoginUseCase(sl()));
  sl.registerLazySingleton<RegisterUseCase>(() => RegisterUseCase(sl()));
  sl.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(remoteDatasource: sl(), preferences: sl()),
  );
  sl.registerLazySingleton<AuthRemoteDatasource>(
    () => AuthRemoteDatasourceImpl(apiClient: sl()),
  );

  // * Products

  sl.registerFactory<ProductsBloc>(
    () => ProductsBloc(
      productsUseCase: sl(),
      productRepository: sl(),
      searchProductUseCase: sl(),
    ),
  );
  sl.registerLazySingleton<GetProductsUseCase>(
    () => GetProductsUseCase(productRepository: sl()),
  );
  sl.registerLazySingleton<SearchProductUseCase>(
    () => SearchProductUseCase(productRepository: sl()),
  );
  sl.registerLazySingleton<ProductRemoteDatasource>(
    () => ProductRemoteDatasourceImpl(apiClient: sl()),
  );
  sl.registerLazySingleton<ProductRepository>(
    () => ProductRepositoryImpl(remoteDatasource: sl()),
  );

  // * Order
  sl.registerFactory<OrderBloc>(
    () => OrderBloc(orderUsecase: sl(), repository: sl()),
  );
  sl.registerLazySingleton<CreateOrderUsecase>(
    () => CreateOrderUsecase(orderRepository: sl()),
  );
  sl.registerLazySingleton<OrderRemoteDataSource>(
    () => OrderRemoteDataSourceImpl(apiClient: sl()),
  );
  sl.registerLazySingleton<OrderRepository>(
    () => OrderRepositoryImpl(remoteDataSource: sl()),
  );

  // * Category and Brand
  sl.registerFactory<CateCubit>(() => CateCubit(repository: sl()));
  sl.registerLazySingleton<CategoryRemoteRepository>(
    () => CategoryRemoteRepositoryImpl(apiClient: sl()),
  );
  sl.registerFactory<BrandCubit>(() => BrandCubit(repository: sl()));
  sl.registerLazySingleton<BrandRemoteRepository>(
    () => BrandRemoteRepositoryImpl(apiClient: sl()),
  );
}
