import 'package:flutter/material.dart';

import '../../../../core/managers/color_manager.dart';
import '../../../../core/managers/font_manager.dart';
import '../../../../core/managers/spacing_manager.dart';
import '../../../../core/managers/typography_manager.dart';

class AuthFooterWidget extends StatelessWidget {
  const AuthFooterWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Hero(
        tag: 'footer_attribution',
        child: Material(
          color: Colors.transparent,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.baseline,
                textBaseline: TextBaseline.alphabetic,
                children: [
                  Text(
                    'by ',
                    style: TypographyManager.getBodySmall(
                      color: ColorManager.black,
                    ).copyWith(fontWeight: FontManager.thin),
                  ),
                  Text(
                    'Codeinfinity',
                    style: TypographyManager.getTitleMedium(
                      color: ColorManager.black,
                    ).copyWith(fontWeight: FontManager.thin),
                  ),
                ],
              ),
              const SizedBox(height: SpacingManager.xxs),
              Row(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.baseline,
                textBaseline: TextBaseline.alphabetic,
                children: [
                  Text(
                    'v ',
                    style: TypographyManager.getBodySmall(
                      color: ColorManager.black,
                    ).copyWith(fontWeight: FontManager.thin),
                  ),
                  Text(
                    '1.0.0',
                    style: TypographyManager.getTitleMedium(
                      color: ColorManager.black,
                    ).copyWith(fontWeight: FontManager.thin),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
