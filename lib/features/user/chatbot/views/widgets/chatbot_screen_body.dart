import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pulse_care/core/utilies/sizes/sized_config.dart';
import 'package:pulse_care/features/user/chatbot/view_models/cubit/chatbot_cubit.dart';
import 'package:pulse_care/features/user/chatbot/views/widgets/chat_input_bar.dart';
import 'package:pulse_care/features/user/chatbot/views/widgets/customer_header.dart';
import 'package:pulse_care/features/user/chatbot/views/widgets/messages_list_view.dart';

class ChatbotScreenBody extends StatelessWidget {
  const ChatbotScreenBody({super.key});

  @override
  Widget build(BuildContext context) {
    var cubit = context.read<ChatbotCubit>();
    return Column(
      children: [
        CustomHeader(title: 'AI Assistant', icon: Icons.rocket),
        SizedBox(height: SizeConfig.height * 0.02),
        MessagesListView(cubit: cubit),
        ChatInputBar(
          cubit: cubit,
        ),
        SizedBox(height: SizeConfig.height * 0.01),
      ],
    );
  }
}
