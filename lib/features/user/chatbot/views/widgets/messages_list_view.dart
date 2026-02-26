import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pulse_care/core/constants/app_constants.dart';
import 'package:pulse_care/core/utilies/sizes/sized_config.dart';
import 'package:pulse_care/core/utilies/styles/app_text_styles.dart';
import 'package:pulse_care/features/user/chatbot/models/message_model.dart';
import 'package:pulse_care/features/user/chatbot/view_models/cubit/chatbot_cubit.dart';
import 'package:pulse_care/features/user/chatbot/views/widgets/chat_message_bubble.dart';
import 'package:pulse_care/features/user/chatbot/views/widgets/chat_thinking_bubble.dart';
import 'package:pulse_care/features/user/dashboard/views/widgets/custom_failure_message.dart';

class MessagesListView extends StatelessWidget {
  const MessagesListView({super.key, required this.cubit});

  final ChatbotCubit cubit;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: BlocBuilder<ChatbotCubit, ChatbotState>(
        builder: (context, state) {
          if (state is ChatbotError) {
            return CustomFailureMesage(errorMessage: state.message);
          }
          if (cubit.messages.isEmpty) {
            var helperMessage = AppConstants.chatbotHelperMessage;
            return ListView.builder(
              padding: EdgeInsets.symmetric(
                vertical: SizeConfig.height * 0.01,
                horizontal: SizeConfig.width * 0.01,
              ),
              itemCount: helperMessage.length + 1,
              itemBuilder: (context, index) {
                if (index == 0) {
                  return Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: SizeConfig.width * 0.04,
                      vertical: SizeConfig.height * 0.03,
                    ),
                    child: Text(
                      "Ask me anything",
                      style: AppTextStyles.title24PrimaryColorW500,
                      textAlign: TextAlign.center,
                    ),
                  );
                }
                final helperMessage =
                    AppConstants.chatbotHelperMessage[index - 1];
                return ChatMessageBubble(
                  key: ValueKey(index),
                  message: MessageModel(message: helperMessage, isUser: true),
                  isHelperMessage: true,
                  onSend: () {
                    cubit.messageTextcontroller.text = helperMessage;
                    cubit.sendMessage();
                  },
                );
              },
            );
          }
          final itemCount =
              cubit.messages.length + (state is ChatbotThinking ? 1 : 0);
          return ListView.builder(
            padding: EdgeInsets.symmetric(
              vertical: SizeConfig.height * 0.01,
              horizontal: SizeConfig.width * 0.01,
            ),
            itemCount: itemCount,
            itemBuilder: (context, index) {
              if (state is ChatbotThinking && index == cubit.messages.length) {
                return const ChatThinkingBubble();
              }
              final message = cubit.messages[index];
              return ChatMessageBubble(
                onSend: () {
                  cubit.sendMessage();
                },
                message: message,
              );
            },
          );
        },
      ),
    );
  }
}

