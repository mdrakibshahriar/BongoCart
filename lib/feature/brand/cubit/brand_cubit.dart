import 'package:bongocart/feature/brand/brand_model.dart';
import 'package:bongocart/feature/brand/brand_repository.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'brand_state.dart';

class BrandCubit extends Cubit<BrandState> {
  final BrandRemoteRepository repository;
  BrandCubit({required this.repository}) : super(const BrandInitial());

  Future<void> fetchBrands() async {
    emit(const BrandLoading());
    try {
      final brands = await repository.getBrands();
      emit(BrandLoaded(brands: brands.brands));
    } catch (e) {
      emit(BrandError(e.toString()));
    }
  }

  void selectedBrand(String? brandName) {
    final currentState = state;
    if (currentState is! BrandLoaded) return;
    if (brandName == null || currentState.selectedBrand == brandName) {
      emit(currentState.copyWith(clearSelectedBrand: true));
    } else {
      emit(currentState.copyWith(selectedBrand: brandName));
    }
  }
}
