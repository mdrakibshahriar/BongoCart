import 'package:bongocart/feature/product/presentation/bloc/products_bloc.dart';
import 'package:bongocart/injection_container.dart' as di;
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  test('registers all dependencies required to create ProductsBloc', () async {
    await di.sl.reset();
    SharedPreferences.setMockInitialValues({});

    await di.init();

    expect(() => di.sl<ProductsBloc>(), returnsNormally);

    await di.sl.reset();
  });
}
