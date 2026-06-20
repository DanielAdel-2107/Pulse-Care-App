part of 'notifications_cubit.dart';

@immutable
sealed class NotificationsState {}

final class NotificationsInitial extends NotificationsState {}

final class NotificationsLoading extends NotificationsState {}

final class NotificationsLoaded extends NotificationsState {}

final class NotificationsFailure extends NotificationsState {
  final String error;
  NotificationsFailure({required this.error});
}
