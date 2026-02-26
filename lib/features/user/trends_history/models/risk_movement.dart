enum TimeFilter { daily, weekly, monthly }

extension TimeFilterX on TimeFilter {
  String get label => switch (this) {
        TimeFilter.daily => 'Daily',
        TimeFilter.weekly => 'Weekly',
        TimeFilter.monthly => 'Monthly',
      };
}
class RiskMovement {
  final String description;
  final double change;

  RiskMovement(this.description, this.change);

  bool get isImprovement => change < 0;
}
