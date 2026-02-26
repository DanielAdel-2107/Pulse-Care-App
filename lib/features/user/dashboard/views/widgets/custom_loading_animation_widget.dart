import 'package:flutter/widgets.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:pulse_care/core/utilies/colors/app_colors.dart';
import 'package:pulse_care/core/utilies/sizes/sized_config.dart';

class CustomLoadingAnimationWidget extends StatelessWidget {
  const CustomLoadingAnimationWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
        child: LoadingAnimationWidget.threeArchedCircle(
      color: AppColors.kPrimaryColor,
      size: SizeConfig.width * 0.4,
    ));
  }
}
