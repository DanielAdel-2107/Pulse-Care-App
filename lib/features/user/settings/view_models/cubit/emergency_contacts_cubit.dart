import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:pulse_care/core/di/dependancy_injection.dart';
import 'package:pulse_care/core/network/supabase/database/add_data.dart';
import 'package:pulse_care/core/network/supabase/database/get_data_with_spacific_id.dart';
import 'package:pulse_care/core/network/supabase/database/remove_data.dart';
import 'package:pulse_care/features/user/profile/models/emergency_contact_model.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

part 'emergency_contacts_state.dart';

class EmergencyContactsCubit extends Cubit<EmergencyContactsState> {
  EmergencyContactsCubit() : super(EmergencyContactsInitial());

  List<EmergencyContact> contacts = [];
  final supabase = getIt<SupabaseClient>();

  getContacts() async {
    try {
      emit(EmergencyContactsLoading());
      final response = await getDataWithSpacificId(
        tableName: "emergency_contacts",
        primaryKey: "user_id",
        id: supabase.auth.currentUser!.id,
      );
      contacts =
          response.map((e) => EmergencyContact.fromJson(e)).toList();
      emit(EmergencyContactsLoaded());
    } catch (e) {
      emit(EmergencyContactsFailure(error: e.toString()));
    }
  }

  addContact({
    required String name,
    required String phone,
    String? relationship,
  }) async {
    try {
      await addData(
        tableName: "emergency_contacts",
        data: {
          'user_id': supabase.auth.currentUser!.id,
          'name': name,
          'phone': phone,
          'relationship': relationship,
        },
      );
      await getContacts();
    } catch (e) {
      emit(EmergencyContactsFailure(error: e.toString()));
    }
  }

  updateContact({
    required String id,
    required String name,
    required String phone,
    String? relationship,
  }) async {
    try {
      await addData(
        tableName: "emergency_contacts",
        data: {
          'id': id,
          'name': name,
          'phone': phone,
          'relationship': relationship,
        },
      );
      await getContacts();
    } catch (e) {
      emit(EmergencyContactsFailure(error: e.toString()));
    }
  }

  deleteContact(String id) async {
    try {
      await removeData(
        tableName: "emergency_contacts",
        data: {'id': id},
      );
      await getContacts();
    } catch (e) {
      emit(EmergencyContactsFailure(error: e.toString()));
    }
  }
}
