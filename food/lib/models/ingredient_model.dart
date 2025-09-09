class Ingredient {
  final String name;
  final String measure;
  final double? amount;

  Ingredient({
    required this.name,
    required this.measure,
    this.amount,
  });

  factory Ingredient.fromRaw(String name, String measure) {
    final parsedAmount = _parseMeasureToDouble(measure);
    return Ingredient(name: name, measure: measure, amount: parsedAmount);
  }
  
  static double? _parseMeasureToDouble(String measure) {
    try {
      final match = RegExp(r'^(\d+\/\d+|\d+\.\d+|\d+)').firstMatch(measure.trim());
      if (match != null) {
        final value = match.group(0)!;
        if (value.contains('/')) {
          final parts = value.split('/');
          final numerator = double.tryParse(parts[0]);
          final denominator = double.tryParse(parts[1]);
          if (numerator != null && denominator != null && denominator != 0) {
            return numerator / denominator;
          }
        } else {
          return double.tryParse(value); 
        }
      }
    } catch (_) {}
    return null;
  }
  String get parsedUnit {
    final result = measure.replaceFirst(RegExp(r'^(\d+\/\d+|\d+\.\d+|\d+)\s*'), '');
    return result.trim();
  }
   String get formattedAmountWithUnit {
    if (amount == null) return parsedUnit;
    final formattedAmount = amount! % 1 == 0 ? amount!.toInt().toString() : amount!.toString();
    return "$formattedAmount $parsedUnit".trim();
  }
}
