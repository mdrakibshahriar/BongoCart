import 'package:bloc/bloc.dart';
import 'package:bongocart/feature/category/cate_model.dart';
import 'package:bongocart/feature/category/cate_repository.dart';
import 'package:equatable/equatable.dart';

part 'cate_state.dart';

class CateCubit extends Cubit<CateState> {
  final CategoryRemoteRepository repository;
  CateCubit({required this.repository}) : super(CateInitial());

  Future<void> fetchCates() async {
    emit(const CateLoading());
    try {
      final cates = await repository.getCates();
      emit(CateLoaded(cates: cates.cates));
    } catch (e) {
      emit(CateError(e.toString()));
    }
  }

  void selectedCate(String? cateName) {
    final currentState = state;
    if (currentState is! CateLoaded) return;
    if (cateName == null || currentState.selectedCate == cateName) {
      emit(currentState.copyWith(clearSelectedCate: true));
    } else {
      emit(currentState.copyWith(selectedCate: cateName));
    }
  }

  Future<void> addCate({required String name, required String imageUrl}) async {
    final currentState = state;
    if (currentState is! CateLoaded || currentState.isAdding) {
      return;
    }
    emit(currentState.copyWith(isAdding: true, clearAddError: true));
    try {
      await repository.addCate(name: name, imageUrl: imageUrl);
      final result = await repository.getCates();
      emit(currentState.copyWith(cates: result.cates, isAdding: false));
    } catch (e) {
      emit(currentState.copyWith(isAdding: false, addError: e.toString()));
    }
  }

  Future<void> updateCate({
    required String id,
    required String name,
    required String imageUrl,
  }) async {
    final currentState = state;

    if (currentState is! CateLoaded) return;

    try {
      await repository.updateCate(id: id, name: name, imageUrl: imageUrl);

      final result = await repository.getCates();

      emit(currentState.copyWith(cates: result.cates));
    } catch (e) {
      emit(CateError(e.toString()));
    }
  }

  Future<void> deleteCate({required String id}) async {
    final currentState = state;

    if (currentState is! CateLoaded) return;

    try {
      await repository.deleteCate(id: id);

      final result = await repository.getCates();

      emit(
        currentState.copyWith(
          cates: result.cates,
          clearSelectedCate: currentState.cates.any(
            (brand) =>
                brand.id == id && brand.name == currentState.selectedCate,
          ),
        ),
      );
    } catch (e) {
      emit(CateError(e.toString()));
    }
  }
}
