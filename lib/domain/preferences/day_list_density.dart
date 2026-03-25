enum DayListDensity {
  comfortable(0),
  compact(1);

  const DayListDensity(this.storageValue);
  final int storageValue;

  static DayListDensity fromStorage(int v) {
    return DayListDensity.values.firstWhere(
      (e) => e.storageValue == v,
      orElse: () => DayListDensity.comfortable,
    );
  }
}
