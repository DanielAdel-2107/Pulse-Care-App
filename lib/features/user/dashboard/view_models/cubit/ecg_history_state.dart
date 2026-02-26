part of 'ecg_history_cubit.dart';

@immutable
sealed class EcgHistoryState {}

final class EcgHistoryInitial extends EcgHistoryState {}

final class EcgHistoryLoading extends EcgHistoryState {}

final class EcgHistoryLoaded extends EcgHistoryState {}

final class EcgHistoryFailure extends EcgHistoryState {
  final String error;
  EcgHistoryFailure({required this.error});
}
