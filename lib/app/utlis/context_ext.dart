import 'package:flutter/material.dart';
import 'package:music_near_me/l10n/app_localizations.dart';

extension ContextExt on BuildContext {
  AppLocalizations get localized {
    return AppLocalizations.of(this)!;
  }
  ColorScheme get color => Theme.of(this).colorScheme;

  TextTheme get textTheme => Theme.of(this).textTheme;
}
