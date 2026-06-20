part of 'emergency_contacts_cubit.dart';

@immutable
sealed class EmergencyContactsState {}

final class EmergencyContactsInitial extends EmergencyContactsState {}

final class EmergencyContactsLoading extends EmergencyContactsState {}

final class EmergencyContactsLoaded extends EmergencyContactsState {}

final class EmergencyContactsFailure extends EmergencyContactsState {
  final String error;
  EmergencyContactsFailure({required this.error});
}
