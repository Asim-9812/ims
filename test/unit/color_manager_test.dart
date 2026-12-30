import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ims/core/managers/color_manager.dart';

void main() {
  group('ColorManager Unit Tests', () {
    test('Brand colors exact hex verification', () {
      expect(ColorManager.primary, const Color(0xFFFD3706));
      expect(ColorManager.black, const Color(0xFF222026));
      expect(ColorManager.success, const Color(0xFF00BF00));
      expect(ColorManager.progress, const Color(0xFF226C87));
      expect(ColorManager.error, const Color(0xFFE03215));
      expect(ColorManager.warning, const Color(0xFFF8D672));
      expect(ColorManager.darkGrey, const Color(0xFFDBDBDB));
      expect(ColorManager.lightGrey, const Color(0xFFF4F4F4));
      expect(ColorManager.grey, const Color(0xFFA7A7A7));
    });
  });
}
