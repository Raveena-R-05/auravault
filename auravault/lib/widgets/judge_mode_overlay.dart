import 'package:flutter/material.dart';

void showJudgeMode(BuildContext context) {
  showModalBottomSheet(
    context: context,
    useSafeArea: true,
    isScrollControlled: true,
    showDragHandle: true,
    builder: (context) {
      final items = [
        'Zero-Knowledge Proofs (simulated) → Prove without exposing data.',
        'Offline Mode → QR works even without internet.',
        'Emergency Fallback ID → temporary rescue proof.',
        'Multi-device recovery → simulated key restore.',
        'Blockchain Trust Layer → animated "ledger log" icon.',
        'Modular & interoperable → bank, hospital, gov.',
        'Voice-based ID → mic icon, disabled for now.',
        'Smart City ready → transport + e-health.',
        'User sovereignty → "You own your ID" badge.',
        'Multi-layer security → Biometric + QR + Ledger.',
        'Global potential → globe icon.',
        'Gamified verification → Green shield, trust badges.',
      ];
      return Padding(
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.military_tech),
                const SizedBox(width: 8),
                Text('Novelty Highlights', style: Theme.of(context).textTheme.titleLarge),
              ],
            ),
            const SizedBox(height: 12),
            ...items.map((e) => ListTile(leading: const Icon(Icons.star_outline), title: Text(e))),
          ],
        ),
      );
    },
  );
}


