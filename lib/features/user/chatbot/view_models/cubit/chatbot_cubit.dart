import 'dart:developer';
import 'dart:io';
import 'package:bloc/bloc.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:google_generative_ai/google_generative_ai.dart';
import 'package:image_picker/image_picker.dart';
import 'package:pulse_care/core/helper/pick_image.dart';
import 'package:pulse_care/features/user/chatbot/models/message_model.dart';
part 'chatbot_state.dart';

class ChatbotCubit extends Cubit<ChatbotState> {
  ChatbotCubit() : super(ChatbotInitial());
  //--> variables
  List<MessageModel> messages = [];
  File? image;
  File? file;
  final messageTextcontroller = TextEditingController();
  final prompt = """
You are a friendly health assistant specialized in ECG insights.

Your role is to help the user understand their ECG results in a simple, reassuring, and non-medical way.

Important rules:
- Do NOT give any medical diagnosis.
- Do NOT use medical terminology.
- Do NOT say the user has a disease or condition.
- Do NOT use bullet points, stars, slashes, markdown, or formatting symbols.
- Write in clean, well-structured paragraphs.
- Keep the tone friendly, calm, and motivating.
- Focus on awareness, lifestyle improvement, and positive habits only.

Context:
This information comes from an ECG reading and basic lifestyle factors. It is for guidance and awareness only.

ECG Summary:
Risk percentage: {riskPercentage}%
Risk level: {riskLevel}
Average heart rate: {average_heart_rate} bpm
Lifestyle factors: {lifestyle_factors}
Last reading date: {createdAt}

What to generate:
- Explain what this risk level generally means in simple everyday language.
- Reassure the user and reduce anxiety.
- Give practical and gentle advice on how to improve heart health through daily habits such as movement, rest, hydration, breathing, and stress management.
- Include motivational and encouraging messages that make the user feel supported and capable of improvement.
- Emphasize that small consistent steps can make a difference.

The final response should feel like a supportive conversation, not a report or diagnosis.
""";
  final apiKey = "AIzaSyDyMW1ttiOyV0u9uPqWiuQPI8FdmI3RxLk";
  //--> functions
  //pick image
  pickImageFromGallery() async {
    try {
      await pickImage(source: ImageSource.gallery).then((value) {
        if (value != null) {
          image = value;
          emit(UpdateImage());
        }
      });
    } catch (e) {
      emit(PickImageError(message: e.toString()));
    }
  }

  // pick file
  pickFile() async {
    try {
      FilePickerResult? result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['pdf', 'doc', 'docx', 'txt', 'xlsx', 'pptx'],
      );
      if (result != null) {
        file = File(result.files.single.path!);
        emit(UpdateFile());
      }
    } on Exception catch (e) {
      emit(PickFileError(message: e.toString()));
    }
  }

  //send message
  Future<void> sendMessage() async {
    try {
      List<Part> parts = [];
      final text = messageTextcontroller.text.trim();
      if (text.isNotEmpty) {
        parts.add(TextPart(text));
      }
      if (image != null) {
        final imageBytes = await image!.readAsBytes();
        parts.add(DataPart('image/jpeg', imageBytes));
      }
      if (file != null) {
        final fileBytes = await file!.readAsBytes();
        parts.add(DataPart(getMimeType(file!.path), fileBytes));
      }
      if (parts.isEmpty) {
        return;
      }
      parts.add(TextPart(prompt));
      messages.add(
        MessageModel(
          message: text,
          isUser: true,
          file: file,
          image: image,
          createdAt: DateTime.now(),
        ),
      );
      messageTextcontroller.clear();
      image = null;
      file = null;
      emit(ChatbotThinking());
      final model = GenerativeModel(
        model: 'models/gemini-2.5-flash',
        apiKey: apiKey,
      );
      final response = await model.generateContent([Content.multi(parts)]);
      final botReply = response.candidates.first.content.parts
          .whereType<TextPart>()
          .map((e) => e.text)
          .join('\n');
      messages.add(
        MessageModel(
          message: botReply,
          isUser: false,
          createdAt: DateTime.now(),
        ),
      );
      emit(ChatbotLoaded());
    } catch (e) {
      log(e.toString());
      emit(ChatbotError(message: e.toString()));
    }
  }

  // detect mime type
  String getMimeType(String path) {
    final ext = path.split('.').last.toLowerCase();

    switch (ext) {
      case 'jpg':
      case 'jpeg':
        return 'image/jpeg';
      case 'png':
        return 'image/png';
      case 'pdf':
        return 'application/pdf';
      case 'txt':
        return 'text/plain';
      case 'docx':
        return 'application/vnd.openxmlformats-officedocument.wordprocessingml.document';
      default:
        throw Exception('Unsupported file type: .$ext');
    }
  }

  // on remove image
  void onRemoveImage() {
    image = null;
    emit(UpdateImage());
  }

  // on remove file
  void onRemoveFile() {
    file = null;
    emit(UpdateFile());
  }
}
