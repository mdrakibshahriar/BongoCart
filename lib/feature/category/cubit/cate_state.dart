part of 'cate_cubit.dart';

sealed class CateState extends Equatable {
  const CateState();

  @override
  List<Object?> get props => [];
}

final class CateInitial extends CateState {}

final class CateLoading extends CateState {
  const CateLoading();
}

final class CateLoaded extends CateState {
  final List<CateModel> cates;
  final String? selectedCate;
  final bool isAdding;
  final String? addError;
  const CateLoaded({
    required this.cates,
    this.selectedCate,
    this.isAdding = false,
    this.addError,
  });

  CateLoaded copyWith({
    List<CateModel>? cates,
    String? selectedCate,
    bool clearSelectedCate = false,
    bool? isAdding,
    String? addError,
    bool clearAddError = false,
  }) {
    return CateLoaded(
      cates: cates ?? this.cates,
      selectedCate: clearSelectedCate
          ? null
          : (selectedCate ?? this.selectedCate),
      isAdding: isAdding ?? this.isAdding,
      addError: clearAddError ? null : addError ?? this.addError,
    );
  }

  @override
  List<Object?> get props => [cates, selectedCate, isAdding, addError];
}

final class CateError extends CateState {
  final String message;
  const CateError(this.message);
  @override
  List<Object?> get props => [message];
}
