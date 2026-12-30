part of 'brand_cubit.dart';

sealed class BrandState extends Equatable {
  const BrandState();

  @override
  List<Object?> get props => [];
}

final class BrandInitial extends BrandState {
  const BrandInitial();
}

final class BrandLoading extends BrandState {
  const BrandLoading();
}

final class BrandLoaded extends BrandState {
  final List<BrandModel> brands;
  final String? selectedBrand;
  final bool isAdding;
  final String? addError;
  const BrandLoaded({
    required this.brands,
    this.selectedBrand,
    this.isAdding = false,
    this.addError,
  });

  BrandLoaded copyWith({
    List<BrandModel>? brands,
    String? selectedBrand,
    bool clearSelectedBrand = false,
    bool? isAdding,
    String? addError,
    bool clearAddError = false,
  }) {
    return BrandLoaded(
      brands: brands ?? this.brands,
      selectedBrand: clearSelectedBrand
          ? null
          : (selectedBrand ?? this.selectedBrand),
      isAdding: isAdding ?? this.isAdding,
      addError: clearAddError ? null : addError ?? this.addError,
    );
  }

  @override
  List<Object?> get props => [brands, selectedBrand, isAdding, addError];
}

final class BrandError extends BrandState {
  final String message;
  const BrandError(this.message);
  @override
  List<Object?> get props => [message];
}
