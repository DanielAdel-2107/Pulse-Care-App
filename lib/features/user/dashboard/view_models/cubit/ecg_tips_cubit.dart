import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:google_generative_ai/google_generative_ai.dart';
import 'package:pulse_care/core/cache/cache_helper.dart';
import 'package:pulse_care/core/di/dependancy_injection.dart';
import 'package:pulse_care/features/user/dashboard/models/ecg_sample_model.dart';
part 'ecg_tips_state.dart';

class EcgTipsCubit extends Cubit<EcgTipsState> {
  EcgTipsCubit() : super(EcgTipsInitial());
  // -- variables
  String tips = "";
  final cacheHelper = getIt<CacheHelper>();
  final apiKey = "AIzaSyDyMW1ttiOyV0u9uPqWiuQPI8FdmI3RxLk";
  // -- methods
  // fetch ECG tips
  fetchEcgTips({required EcgRecordModel ecg}) async {
    try {
      emit(EcgTipsLoading());
      if (cacheHelper.getLastEcgRecord()?.createdAt == ecg.createdAt &&
          cacheHelper.getLastEcgRecordTrips() != null) {
        tips = cacheHelper.getLastEcgRecordTrips() ?? "";
        emit(EcgTipsLoaded());
        return;
      }
      final model = GenerativeModel(
        model: 'models/gemini-2.5-flash',
        apiKey: apiKey,
      );
      final prompt = """
You are a professional cardiology assistant.
I will provide the latest ECG summary of a user.
Your task is to generate **concise, actionable health tips** based **only on the provided data**.
Return **ONLY a single string** containing all tips.
- Start each tip with an appropriate emoji (❤️, ⚡, 🏃, 🥗, 💧, 🛌, etc.).
- Do NOT include placeholders, example data, explanations, or any extra text.
- Do NOT include any brackets, asterisks, or formatting characters.
- Separate each tip with the symbol `%` (percent sign) if there are multiple tips.
- Use as many tips as appropriate based on the user's condition.

ECG Summary:
- Average heart rate: ${ecg.samplingRate} bpm
- Heart rate variability: ${ecg.values} 
- Risk percentage: ${ecg.riskPercentage}%
- Risk level: ${ecg.riskLevel}
- Last reading date: ${ecg.createdAt}""";
      final response = await model.generateContent([
        Content.multi([TextPart(prompt)])
      ]);
      if (response.candidates.isEmpty) {
        emit(EcgTipsFailure('No response from AI.'));
        return;
      }
      final botReply = response.candidates.first.content.parts
          .whereType<TextPart>()
          .map((e) => e.text)
          .join('\n');
      tips = botReply;
      await cacheHelper.saveLastEcgRecordTrips(botReply);
      emit(EcgTipsLoaded());
    } catch (e) {
      emit(EcgTipsFailure(e.toString()));
    }
  }
}
