import 'package:flutter/material.dart';
import 'package:pulse_care/core/utilies/sizes/sized_config.dart';
import 'package:shimmer/shimmer.dart';

class TipsForEcgRiskShimmer extends StatelessWidget {
  const TipsForEcgRiskShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: Colors.grey.shade300,
      highlightColor: Colors.grey.shade100,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: List.generate(
          3,
          (index) => Padding(
            padding: EdgeInsets.symmetric(vertical: SizeConfig.height * 0.008),
            child: Container(
              width: double.infinity,
              height: SizeConfig.height * 0.02,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(8),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
