import 'dart:io';

class MessageModel {
  final String? message;
  final bool isUser;
  final DateTime? createdAt;
  final File? image, file;
  MessageModel({
    this.message,
    required this.isUser,
    this.createdAt,
    this.image,
    this.file,
  });
}
