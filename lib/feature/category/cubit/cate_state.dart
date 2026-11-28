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
  const CateLoaded({required this.cates, this.selectedCate});

  CateLoaded copyWith({
    List<CateModel>? cates,
    String? selectedCate,
    bool clearSelectedCate = false,
  }) {
    return CateLoaded(
      cates: cates ?? this.cates,
      selectedCate: clearSelectedCate
          ? null
          : (selectedCate ?? this.selectedCate),
    );
  }

  @override
  List<Object?> get props => [cates, selectedCate];
}

final class CateError extends CateState {
  final String message;
  const CateError(this.message);
  @override
  List<Object?> get props => [message];
}
