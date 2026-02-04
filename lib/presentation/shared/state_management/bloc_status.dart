// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
abstract class BlocStatus with BlocStatusMixin {
  @override
  final Iterable<BlocStatusType> status;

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
  Iterable<BlocStatusType> get status;

  // -----------------------------------------------------
  Set<BlocStatusType> addStatus(BlocStatusType newStatus) {
    if (newStatus.isInitial) {
      return { BlocStatusType.initial};
    }

    // Lógica de exclusión
    final internalStatus = Set<BlocStatusType>.from(status);
    internalStatus.remove(BlocStatusType.initial);
    
    // Lógica de exclusión
    if (newStatus.isSuccess) internalStatus.remove(BlocStatusType.failure);
    if (newStatus.isFailure) internalStatus.remove(BlocStatusType.success);

    internalStatus.add(newStatus);
    return internalStatus;
  }
  // -----------------------------------------------------
  Set<BlocStatusType>? updateStatus(Set<BlocStatusType>? newStatus) {
    if ( newStatus == null ) {
      return null;
    }
    
    if (newStatus.contains(BlocStatusType.initial) || newStatus.isEmpty ) {
      return {BlocStatusType.initial};
    }

    // Lógica de exclusión
    final internalStatus = Set<BlocStatusType>.from(newStatus);
    internalStatus.remove(BlocStatusType.initial);
    
    // Lógica de exclusión
    if (newStatus.contains(BlocStatusType.success)) internalStatus.remove(BlocStatusType.failure);
    if (newStatus.contains(BlocStatusType.failure)) internalStatus.remove(BlocStatusType.success);

    return internalStatus;
  }
  // -----------------------------------------------------
  Set<BlocStatusType> removeStatus(BlocStatusType newStatus) {
    final internalStatus = Set<BlocStatusType>.from(status);
    internalStatus.remove(newStatus);
    return internalStatus;
  }
  // -----------------------------------------------------
  Set<BlocStatusType> resetStatus () => { BlocStatusType.initial };
  // -----------------------------------------------------

  bool get isInitial  => ( status.isEmpty || status.contains(BlocStatusType.initial));
  bool get isEditing  => status.contains(BlocStatusType.editing);
  bool get isLoading  => status.contains(BlocStatusType.loading);
  bool get isSuccess  => status.contains(BlocStatusType.success);
  bool get isFailure  => status.contains(BlocStatusType.failure);

  bool get isNotInitial  => ! status.contains(BlocStatusType.initial);
  bool get isNotEditing  => ! status.contains(BlocStatusType.editing);
  bool get isNotLoading  => ! status.contains(BlocStatusType.loading);
  bool get isNotSuccess  => ! status.contains(BlocStatusType.success);
  bool get isNotFailure  => ! status.contains(BlocStatusType.failure);
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~