import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pulse_care/core/utilies/sizes/sized_config.dart';
import 'package:pulse_care/core/utilies/styles/app_text_styles.dart';
import 'package:pulse_care/features/user/chatbot/view_models/cubit/chatbot_cubit.dart';

class ChatBotTextField extends StatelessWidget {
  const ChatBotTextField({super.key, required this.cubit});

  final ChatbotCubit cubit;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ChatbotCubit, ChatbotState>(
      buildWhen: (previous, current) =>
          current is ChatbotThinking || previous is ChatbotThinking,
      builder: (context, state) {
        return Expanded(
          child: TextField(
            controller: cubit.messageTextcontroller,
            enabled: state is! ChatbotThinking,
            decoration: InputDecoration(
              hintText: 'Ask anything...',
              hintStyle: AppTextStyles.title16GreyW500,
              border: InputBorder.none,
              contentPadding: EdgeInsets.symmetric(
                vertical: SizeConfig.height * 0.02,
              ),
            ),
            maxLines: null,
            style: AppTextStyles.title16Black,
          ),
        );
      },
    );
  }
}
