part of 'filter_ecg_records_cubit.dart';

@immutable
sealed class FilterEcgRecordsState {}

final class FilterEcgRecordsInitial extends FilterEcgRecordsState {}

final class FilterEcgRecordsLoading extends FilterEcgRecordsState {}

final class FilterEcgRecordsLoaded extends FilterEcgRecordsState {}

final class FilterEcgRecordsFailure extends FilterEcgRecordsState {
  final String message;
  FilterEcgRecordsFailure({required this.message});
}
// 
final class ChangeFilterByRiskLevel extends FilterEcgRecordsState {
  final int riskLevelIndex;
  ChangeFilterByRiskLevel({required this.riskLevelIndex});
}