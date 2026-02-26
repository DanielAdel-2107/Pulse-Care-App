import 'package:flutter/material.dart';
import 'package:pulse_care/core/utilies/sizes/sized_config.dart';
import 'package:pulse_care/core/utilies/styles/app_text_styles.dart';
import 'package:pulse_care/features/user/chatbot/views/widgets/animated_dot.dart';

class ChatThinkingBubble extends StatelessWidget {
  const ChatThinkingBubble({super.key});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Padding(
        padding: EdgeInsets.symmetric(
          vertical: SizeConfig.height * 0.008,
          horizontal: SizeConfig.width * 0.02,
        ),
        child: Container(
          constraints: BoxConstraints(maxWidth: SizeConfig.width * 0.75),
          padding: EdgeInsets.symmetric(
            horizontal: SizeConfig.width * 0.04,
            vertical: SizeConfig.height * 0.02,
          ),
          decoration: BoxDecoration(
            color: Colors.grey[200],
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(18),
              topRight: Radius.circular(18),
              bottomLeft: Radius.circular(18),
              bottomRight: Radius.circular(4),
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 8,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              SizedBox(
                width: SizeConfig.width * 0.05,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: List.generate(
                    3,
                    (index) => AnimatedDot(delay: index * 200),
                  ),
                ),
              ),
              SizedBox(width: SizeConfig.width * 0.02),
              Text("Thinking...", style: AppTextStyles.title16BlackW500),
            ],
          ),
        ),
      ),
    );
  }
}
