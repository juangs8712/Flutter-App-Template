// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
abstract class BlocStatus with BlocStatusMixin {
  @override
  final BlocStatusType status;

  const BlocStatus({ required this.status });
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
enum BlocStatusType {
  initial,
  editing,
  loading,
  success,
  failure;

  bool get isInitial  => this == BlocStatusType.initial;
  bool get isEditing  => this == BlocStatusType.editing;
  bool get isLoading  => this == BlocStatusType.loading;
  bool get isSuccess  => this == BlocStatusType.success;
  bool get isFailure  => this == BlocStatusType.failure;
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
mixin BlocStatusMixin {
  BlocStatusType get status;

  bool get isInitial  => status.isInitial;
  bool get isEditing  => status.isEditing;
  bool get isLoading  => status.isLoading;
  bool get isSuccess  => status.isSuccess;
  bool get isFailure  => status.isFailure;

  bool get isNotInitial  => ! status.isInitial;
  bool get isNotEditing  => ! status.isEditing;
  bool get isNotLoading  => ! status.isLoading;
  bool get isNotSuccess  => ! status.isSuccess;
  bool get isNotFailure  => ! status.isFailure;
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~