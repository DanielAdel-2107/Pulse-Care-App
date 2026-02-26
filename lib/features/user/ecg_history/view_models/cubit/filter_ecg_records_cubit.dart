import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:pulse_care/core/constants/app_constants.dart';
import 'package:pulse_care/features/user/dashboard/models/ecg_sample_model.dart';

part 'filter_ecg_records_state.dart';

class FilterEcgRecordsCubit extends Cubit<FilterEcgRecordsState> {
  FilterEcgRecordsCubit({required this.records})
      : super(FilterEcgRecordsInitial()) {
    visibleRecords = records;
  }
  // -- variables
  List<EcgRecordModel> records;
  List<EcgRecordModel> visibleRecords = [];
  // -- methods
  // change filter by risk level
  void changeFilter({required int riskLevelIndex}) {
    emit(ChangeFilterByRiskLevel(riskLevelIndex: riskLevelIndex));
    filterRecords(
        riskLevel: AppConstants.ecgFilters[riskLevelIndex].toLowerCase());
  }

  // filter records based on selected filters
  filterRecords({required String riskLevel}) {
    try {
      if (riskLevel.isEmpty || riskLevel == AppConstants.ecgFilters[0].toLowerCase()) {
        visibleRecords = records;
        emit(FilterEcgRecordsLoaded());
        return;
      } else {
        visibleRecords = records
            .where((record) =>
                record.riskStatus.toLowerCase() == riskLevel.toLowerCase())
            .toList();
      }
      emit(FilterEcgRecordsLoaded());
    } on Exception catch (e) {
      visibleRecords = [];
      emit(FilterEcgRecordsFailure(message: e.toString()));
    }
  }
}
