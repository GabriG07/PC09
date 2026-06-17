import 'package:flutter/foundation.dart';

enum Team { team1, team2 }

class ScoreboardViewModel extends ChangeNotifier {
  int _team1Score = 0;
  int _team2Score = 0;

  Team? _lastTeam;
  int? _lastPoints;

  int get team1Score => _team1Score;
  int get team2Score => _team2Score;

  bool get canUndo => _lastTeam != null;

  void addPoints(Team team, int points) {
    if (team == Team.team1) {
      _team1Score += points;
    } else {
      _team2Score += points;
    }

    _lastTeam = team;
    _lastPoints = points;

    notifyListeners();
  }

  void undoLastPlay() {
    if (!canUndo) return;

    if (_lastTeam == Team.team1) {
      _team1Score -= _lastPoints!;
    } else {
      _team2Score -= _lastPoints!;
    }

    _lastTeam = null;
    _lastPoints = null;

    notifyListeners();
  }
}