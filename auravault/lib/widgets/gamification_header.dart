import 'package:flutter/material.dart';
import '../state/app_state.dart';

class GamificationHeader extends StatelessWidget {
  const GamificationHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final app = AppStateProvider.of(context);
    final scheme = Theme.of(context).colorScheme;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            CircleAvatar(
              backgroundColor: scheme.primary,
              foregroundColor: Colors.white,
              child: Text(app.level.toString()),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Level ${app.level} · ${app.points} pts', style: Theme.of(context).textTheme.titleMedium),
                  const SizedBox(height: 6),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: LinearProgressIndicator(
                      minHeight: 8,
                      value: app.progressToNextLevel,
                      backgroundColor: scheme.surfaceVariant,
                      color: scheme.secondary,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Row(
                  children: [
                    const Icon(Icons.local_fire_department, color: Colors.orange),
                    const SizedBox(width: 4),
                    Text('${app.streakDays}d'),
                  ],
                ),
                const SizedBox(height: 6),
                IconButton(
                  tooltip: 'Rewards',
                  onPressed: () => _showRewards(context),
                  icon: const Icon(Icons.emoji_events_outlined),
                )
              ],
            )
          ],
        ),
      ),
    );
  }

  void _showRewards(BuildContext context) {
    final app = AppStateProvider.of(context);
    showModalBottomSheet(
      context: context,
      useSafeArea: true,
      showDragHandle: true,
      builder: (_) => Padding(
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(children: [const Icon(Icons.emoji_events), const SizedBox(width: 8), Text('Rewards & Badges', style: Theme.of(context).textTheme.titleLarge)]),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                _badge('Story Pro', app.achievements.contains('Story Pro')),
                _badge('Proof Crafter', app.achievements.contains('Proof Crafter')),
                _badge('Reputation Guru', app.achievements.contains('Reputation Guru')),
                _badge('Bio Verified', app.achievements.contains('Bio Verified')),
                _badge('Green Shield', app.achievements.contains('Green Shield')),
              ],
            )
          ],
        ),
      ),
    );
  }

  Widget _badge(String name, bool unlocked) {
    return Chip(
      avatar: Icon(unlocked ? Icons.verified : Icons.lock_outline, color: unlocked ? Colors.green : null),
      label: Text(name),
      side: unlocked ? null : const BorderSide(style: BorderStyle.solid),
      backgroundColor: unlocked ? Colors.green.withOpacity(0.15) : null,
    );
  }
}



