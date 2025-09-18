import 'package:flutter/material.dart';
import 'package:qr_flutter/qr_flutter.dart';
import '../../state/app_state.dart';

class ReputationHubScreen extends StatefulWidget {
  const ReputationHubScreen({super.key});

  @override
  State<ReputationHubScreen> createState() => _ReputationHubScreenState();
}

class _ReputationHubScreenState extends State<ReputationHubScreen> {
  String? proof;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: const [
            Chip(label: Text('Loan repaid')),
            Chip(label: Text('Aid received')),
            Chip(label: Text('Volunteer hours 120+')),
            Chip(label: Text('No fraud flags')),
          ],
        ),
        const SizedBox(height: 16),
        ElevatedButton.icon(
          onPressed: () {
            setState(() {
              proof = '{"proof":"3+ attestations"}';
            });
            AppStateProvider.of(context).awardPoints(12, reason: 'Reputation proof', achievement: 'Reputation Guru');
          },
          icon: const Icon(Icons.qr_code),
          label: const Text('Generate Reputation Proof'),
        ),
        if (proof != null) ...[
          const SizedBox(height: 16),
          Center(child: QrImageView(data: proof!, size: 220)),
          const SizedBox(height: 8),
          SelectableText(proof!),
        ],
      ],
    );
  }
}


