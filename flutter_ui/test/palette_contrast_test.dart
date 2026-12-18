import 'package:emotional_ui/theme/emo_palette.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

double ratio(Color a, Color b) {
  final la = a.computeLuminance();
  final lb = b.computeLuminance();
  final hi = la > lb ? la : lb;
  final lo = la > lb ? lb : la;
  return (hi + 0.05) / (lo + 0.05);
}

void main() {
  for (final (name, p) in [
    ('light', EmoPalette.light),
    ('dark', EmoPalette.dark),
  ]) {
    group('$name palette', () {
      final backgrounds = {
        'canvas': p.canvas,
        'surface': p.surface,
        'surfaceRaised': p.surfaceRaised,
        'surfaceSunken': p.surfaceSunken,
      };
      final texts = {
        'textPrimary': p.textPrimary,
        'textSecondary': p.textSecondary,
        'textTertiary': p.textTertiary,
      };
      for (final text in texts.entries) {
        for (final bg in backgrounds.entries) {
          test('${text.key} is readable on ${bg.key}', () {
            expect(ratio(text.value, bg.value), greaterThanOrEqualTo(4.5));
          });
        }
      }

      test('text on the brand colour is readable', () {
        expect(ratio(p.onAccent, p.brand), greaterThanOrEqualTo(3));
      });
    });
  }
}
