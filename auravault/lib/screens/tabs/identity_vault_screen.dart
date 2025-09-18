import 'package:flutter/material.dart';
import 'package:qr_flutter/qr_flutter.dart';
import '../../state/app_state.dart';

class IdentityVaultScreen extends StatefulWidget {
  const IdentityVaultScreen({super.key});

  @override
  State<IdentityVaultScreen> createState() => _IdentityVaultScreenState();
}

class _IdentityVaultScreenState extends State<IdentityVaultScreen> {
  String? proof;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Card(
          child: ListTile(
            leading: const Icon(Icons.badge_outlined),
            title: const Text('Age Proof'),
            subtitle: const Text('age >= 18'),
          ),
        ),
        Card(
          child: ListTile(
            leading: const Icon(Icons.flag_outlined),
            title: const Text('Citizenship Proof'),
            subtitle: const Text('citizen == true'),
          ),
        ),
        const SizedBox(height: 16),
        ElevatedButton.icon(
          onPressed: () {
            setState(() {
              proof = '{"proof":"age>=18"}';
            });
            AppStateProvider.of(context).awardPoints(10, reason: 'Generated proof', achievement: 'Proof Crafter');
          },
          icon: const Icon(Icons.qr_code),
          label: const Text('Generate Proof'),
        ),
        if (proof != null) ...[
          const SizedBox(height: 16),
          Center(
            child: QrImageView(
              data: proof!,
              size: 220,
            ),
          ),
          const SizedBox(height: 8),
          SelectableText(proof!),
        ],
      ],
    );
  }
}


