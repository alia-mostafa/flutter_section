import 'package:flutter/material.dart';
import 'package:graduation_project/core/theme/values_manager.dart';
import 'package:graduation_project/core/constants/assets_manager.dart';

class BrandLogo extends StatelessWidget {
  const BrandLogo({super.key, this.size});

  final double? size;

  @override
  Widget build(BuildContext context) {
    final logoSize = size ?? (MediaQuery.of(context).size.width * 0.35).clamp(AppSize.s100, AppSize.s200);
    return Center(
      child: Image.asset(
        AssetsManager.logoAppIcon,
        width: logoSize,
        height: logoSize,
        errorBuilder: (context, error, stackTrace) => SizedBox(width: logoSize, height: logoSize)
      ),
    );
  }
}
