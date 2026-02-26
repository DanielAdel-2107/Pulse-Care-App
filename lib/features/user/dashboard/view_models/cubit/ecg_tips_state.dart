part of 'ecg_tips_cubit.dart';

@immutable
sealed class EcgTipsState {}

final class EcgTipsInitial extends EcgTipsState {}
final class EcgTipsLoading extends EcgTipsState {}
final class EcgTipsLoaded extends EcgTipsState {}
final class EcgTipsFailure extends EcgTipsState {
  final String errorMessage;
  EcgTipsFailure(this.errorMessage);
}