import 'package:flutter/material.dart';
import 'package:pulse_care/core/utilies/colors/app_colors.dart';
import 'package:pulse_care/core/utilies/sizes/sized_config.dart';
import 'package:pulse_care/core/utilies/styles/app_text_styles.dart';
import 'package:pulse_care/features/user/chatbot/models/message_model.dart';
import 'package:pulse_care/features/user/chatbot/views/widgets/helper_message.dart';

class ChatMessageBubble extends StatelessWidget {
  final MessageModel message;
  final bool isHelperMessage;
  final VoidCallback? onSend;

  const ChatMessageBubble({
    super.key,
    required this.message,
    this.isHelperMessage = false,
    this.onSend,
  });

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: message.isUser ? Alignment.centerRight : Alignment.centerLeft,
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
            color: message.isUser
                ? isHelperMessage
                      ? Colors.grey[200]
                      : AppColors.kPrimaryColor
                : Colors.grey[200],
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(18),
              topRight: Radius.circular(18),
              bottomLeft: message.isUser
                  ? Radius.circular(18)
                  : Radius.circular(4),
              bottomRight: message.isUser
                  ? Radius.circular(4)
                  : Radius.circular(18),
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 8,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: isHelperMessage
              ? HelperMessage(message: message.message!, onSend: onSend)
              : Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (message.message != null && message.message!.isNotEmpty)
                      Padding(
                        padding: EdgeInsets.only(
                          bottom: SizeConfig.height * 0.01,
                        ),
                        child: Text(
                          message.message!,
                          style: AppTextStyles.title16Black.copyWith(
                            color: message.isUser ? Colors.white : Colors.black87,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    if (message.image != null)
                      ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Image.file(
                          message.image!,
                          width: SizeConfig.width * 0.5,
                          height: SizeConfig.height * 0.25,
                          fit: BoxFit.cover,
                        ),
                      ),
                    if (message.file != null)
                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: SizeConfig.width * 0.02,
                          vertical: SizeConfig.height * 0.01,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.insert_drive_file,
                              color: message.isUser
                                  ? Colors.white
                                  : Colors.black87,
                            ),
                            SizedBox(width: SizeConfig.width * 0.02),
                            Flexible(
                              child: Text(
                                message.file!.path.split('/').last,
                                style: AppTextStyles.title14Black.copyWith(
                                  color: message.isUser
                                      ? Colors.white
                                      : Colors.black87,
                                ),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ],
                        ),
                      ),
                  ],
                ),
        ),
      ),
    );
  }
}
