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
  const BrandLoaded({required this.brands, this.selectedBrand});

  BrandLoaded copyWith({
    List<BrandModel>? brands,
    String? selectedBrand,
    bool clearSelectedBrand = false,
  }) {
    return BrandLoaded(
      brands: brands ?? this.brands,
      selectedBrand: clearSelectedBrand
          ? null
          : (selectedBrand ?? this.selectedBrand),
    );
  }

  @override
  List<Object?> get props => [brands, selectedBrand];
}

final class BrandError extends BrandState {
  final String message;
  const BrandError(this.message);
  @override
  List<Object?> get props => [message];
}
