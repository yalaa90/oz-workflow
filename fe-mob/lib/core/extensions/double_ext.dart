extension DoubleExt on double {
  String get toFixed1 => toStringAsFixed(1);

  String get toFixed2 => toStringAsFixed(2);

  String get toPercentage => '${(this * 100).toInt()}%';

  bool get isLowConfidence => this < 0.80;

  bool get isMediumConfidence => this >= 0.80 && this < 0.95;
}
