import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pulse_care/core/utilies/colors/app_colors.dart';
import 'package:pulse_care/core/utilies/sizes/sized_config.dart';
import 'package:pulse_care/features/user/chatbot/view_models/cubit/chatbot_cubit.dart';
import 'package:pulse_care/features/user/chatbot/views/widgets/attachment_preview.dart';
import 'package:pulse_care/features/user/chatbot/views/widgets/chatbot_text_field.dart';
import 'package:pulse_care/features/user/chatbot/views/widgets/pick_file.dart';

class ChatInputBar extends StatelessWidget {
  final ChatbotCubit cubit;

  const ChatInputBar({super.key, required this.cubit});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.all(SizeConfig.width * 0.02),
      padding: EdgeInsets.symmetric(
        horizontal: SizeConfig.width * 0.02,
        vertical: SizeConfig.height * 0.01,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: AppColors.kPrimaryColor, width: 2),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          BlocBuilder<ChatbotCubit, ChatbotState>(
            buildWhen: (previous, current) =>
                current is UpdateFile ||
                current is UpdateImage ||
                previous is UpdateFile ||
                previous is UpdateImage,
            builder: (context, state) {
              return AttachmentPreview(
                image: cubit.image,
                file: cubit.file,
                onRemoveImage: () {
                  cubit.onRemoveImage();
                },
                onRemoveFile: () {
                  cubit.onRemoveFile();
                },
              );
            },
          ),
          Row(
            children: [
              PickFile(cubit: cubit),
              ChatBotTextField(cubit: cubit),
              AnimatedContainer(
                duration: const Duration(milliseconds: 500),
                child: IconButton(
                  onPressed: () {
                    cubit.sendMessage();
                  },
                  icon: Icon(
                    Icons.send,
                    color: AppColors.kPrimaryColor,
                    size: SizeConfig.width * 0.06,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}


