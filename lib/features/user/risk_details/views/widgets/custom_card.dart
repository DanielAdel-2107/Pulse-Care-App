import 'package:flutter/material.dart';
import 'package:pulse_care/core/utilies/colors/app_colors.dart';

class CustomCard extends StatelessWidget {
  final Widget child;
  final String? title;
  final EdgeInsetsGeometry? padding;
  const CustomCard({required this.child, this.title, this.padding});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: padding ??
          const EdgeInsets.symmetric(
            horizontal: 20,
            vertical: 16,
          ),
      decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
                color: Colors.black.withOpacity(0.08),
                blurRadius: 16,
                offset: const Offset(0, 8)),
          ]),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        if (title != null) ...[
          Row(children: [
            Icon(Icons.info_outline, color: AppColors.kPrimaryColor, size: 20),
            const SizedBox(width: 8),
            Expanded(
                child: Text(title!,
                    style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF1B4332))))
          ]),
          const SizedBox(height: 16),
        ],
        child,
      ]),
    );
  }
}
