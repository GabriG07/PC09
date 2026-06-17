import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:pc09/viewmodel.dart';
import 'l10n/app_localizations.dart';

class ScoreboardScreen extends StatelessWidget {
  const ScoreboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    final vm = context.watch<ScoreboardViewModel>();

    return Scaffold(
      appBar: AppBar(title: Text(l10n.appTitle)),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            _ScoreBoard(
              team1Label: l10n.team1,
              team2Label: l10n.team2,
              team1Score: vm.team1Score,
              team2Score: vm.team2Score,
            ),

            Row(
              children: [
                Expanded(
                  child: _TeamButtons(
                    teamLabel: l10n.team1,
                    onFreeThrow: () => vm.addPoints(Team.team1, 1),
                    onTwoPoints: () => vm.addPoints(Team.team1, 2),
                    onThreePoints: () => vm.addPoints(Team.team1, 3),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _TeamButtons(
                    teamLabel: l10n.team2,
                    onFreeThrow: () => vm.addPoints(Team.team2, 1),
                    onTwoPoints: () => vm.addPoints(Team.team2, 2),
                    onThreePoints: () => vm.addPoints(Team.team2, 3),
                  ),
                ),
              ],
            ),

            SizedBox(
              width: double.infinity,
              child: FilledButton.tonalIcon(
                onPressed: vm.canUndo ? vm.undoLastPlay : null,
                icon: const Icon(Icons.undo),
                label: Text(l10n.undoLastPlay),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ScoreBoard extends StatelessWidget {
  const _ScoreBoard({
    required this.team1Label,
    required this.team2Label,
    required this.team1Score,
    required this.team2Score,
  });

  final String team1Label;
  final String team2Label;
  final int team1Score;
  final int team2Score;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    Widget side(String label, int score) {
      return Column(
        children: [
          Text(label, style: theme.textTheme.titleMedium),
          Text(
            '$score',
            style: theme.textTheme.displayLarge?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      );
    }

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        side(team1Label, team1Score),
        Text('x', style: theme.textTheme.headlineMedium),
        side(team2Label, team2Score),
      ],
    );
  }
}

class _TeamButtons extends StatelessWidget {
  const _TeamButtons({
    required this.teamLabel,
    required this.onFreeThrow,
    required this.onTwoPoints,
    required this.onThreePoints,
  });

  final String teamLabel;
  final VoidCallback onFreeThrow;
  final VoidCallback onTwoPoints;
  final VoidCallback onThreePoints;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Column(
      children: [
        Text(teamLabel, style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: 8),
        ElevatedButton(onPressed: onFreeThrow, child: Text(l10n.freeThrow)),
        const SizedBox(height: 8),
        ElevatedButton(onPressed: onTwoPoints, child: Text(l10n.twoPoints)),
        const SizedBox(height: 8),
        ElevatedButton(onPressed: onThreePoints, child: Text(l10n.threePoints)),
      ],
    );
  }
}