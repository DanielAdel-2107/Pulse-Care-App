import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:pulse_care/core/cache/cache_helper.dart';
import 'package:pulse_care/core/di/dependancy_injection.dart';
import 'package:pulse_care/core/network/supabase/database/get_data_with_spacific_id.dart';
import 'package:pulse_care/core/services/notification_service.dart';
import 'package:pulse_care/features/user/dashboard/models/ecg_sample_model.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
part 'ecg_history_state.dart';

class EcgHistoryCubit extends Cubit<EcgHistoryState> {
  EcgHistoryCubit() : super(EcgHistoryInitial());
  // -- variables
  List<EcgRecordModel> ecgRecords = [];
  EcgRecordModel? lastEcgRecord;
  final supabase = getIt<SupabaseClient>();
  final cacheHelper = getIt<CacheHelper>();
  final _notificationService = NotificationService();
  // -- methods
  // get ECG records
  getEcgRecords() async {
    try {
      emit(EcgHistoryLoading());
      final response = await getDataWithSpacificId(
          tableName: "ecg_records",
          primaryKey: "user_id",
          id: supabase.auth.currentUser!.id);
      ecgRecords = response.map((e) => EcgRecordModel.fromJson(e)).toList();

      _notificationService.checkAndCreateEcgNotifications(response);
      _notificationService.checkAndCreateMissedReadingNotification(response);
      _notificationService.createDailyHeartTip();

      if (ecgRecords.isEmpty) {
        emit(EcgHistoryLoaded());
        return;
      }
      lastEcgRecord = ecgRecords.last;
      if (cacheHelper.getLastEcgRecord() == null) {
        await cacheHelper.saveLastEcgRecord(lastEcgRecord!);
      }
      emit(EcgHistoryLoaded());
    } catch (e) {
      emit(EcgHistoryFailure(error: e.toString()));
    }
  }
}
