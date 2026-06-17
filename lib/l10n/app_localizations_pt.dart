// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get appTitle => 'Placar de Basquete';

  @override
  String get team1 => 'Time 1';

  @override
  String get team2 => 'Time 2';

  @override
  String get freeThrow => 'Lance Livre';

  @override
  String get twoPoints => '2 Pontos';

  @override
  String get threePoints => '3 Pontos';

  @override
  String get undoLastPlay => 'Voltar Lance';

  @override
  String scoreOf(String team, int points) {
    return '$team: $points';
  }
}
