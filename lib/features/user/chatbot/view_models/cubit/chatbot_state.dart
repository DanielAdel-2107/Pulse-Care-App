part of 'chatbot_cubit.dart';

@immutable
sealed class ChatbotState {}

final class ChatbotInitial extends ChatbotState {}

final class ChatbotThinking extends ChatbotState {}

final class ChatbotError extends ChatbotState {
  final String message;
  ChatbotError({required this.message});
}

final class ChatbotLoaded extends ChatbotState {}

final class UpdateImage extends ChatbotState {}
final class UpdateFile extends ChatbotState {}

final class PickImageError extends ChatbotState {
  final String message;
  PickImageError({required this.message});
}

final class PickFileError extends ChatbotState {
  final String message;
  PickFileError({required this.message});
}