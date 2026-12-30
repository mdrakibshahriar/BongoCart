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

  Future<void> addBrand({
    required String name,
    required String imageUrl,
  }) async {
    final currentState = state;
    if (currentState is! BrandLoaded || currentState.isAdding) {
      return;
    }
    emit(currentState.copyWith(isAdding: true, clearAddError: true));
    try {
      await repository.addBrand(name: name, imageUrl: imageUrl);
      final result = await repository.getBrands();
      emit(currentState.copyWith(brands: result.brands, isAdding: false));
    } catch (e) {
      emit(currentState.copyWith(isAdding: false, addError: e.toString()));
    }
  }

  Future<void> updateBrand({
    required String id,
    required String name,
    required String imageUrl,
  }) async {
    final currentState = state;

    if (currentState is! BrandLoaded) return;

    try {
      await repository.updateBrand(id: id, name: name, imageUrl: imageUrl);

      final result = await repository.getBrands();

      emit(currentState.copyWith(brands: result.brands));
    } catch (e) {
      emit(BrandError(e.toString()));
    }
  }

  Future<void> deleteBrand({required String id}) async {
    final currentState = state;

    if (currentState is! BrandLoaded) return;

    try {
      await repository.deleteBrand(id: id);

      final result = await repository.getBrands();

      emit(
        currentState.copyWith(
          brands: result.brands,
          clearSelectedBrand: currentState.brands.any(
            (brand) =>
                brand.id == id && brand.name == currentState.selectedBrand,
          ),
        ),
      );
    } catch (e) {
      emit(BrandError(e.toString()));
    }
  }
}
