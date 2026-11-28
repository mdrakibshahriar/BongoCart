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
}
