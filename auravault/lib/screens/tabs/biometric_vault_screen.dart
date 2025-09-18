import 'package:animations/animations.dart';
import 'package:flutter/material.dart';
import '../../state/app_state.dart';

class BiometricVaultScreen extends StatefulWidget {
  const BiometricVaultScreen({super.key});

  @override
  State<BiometricVaultScreen> createState() => _BiometricVaultScreenState();
}

class _BiometricVaultScreenState extends State<BiometricVaultScreen> {
  bool enrolled = false;
  bool? verified; // null = idle, true/false = result

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Row(
          children: [
            Expanded(child: _shardCard('Shard 1', Icons.fingerprint)),
            Expanded(child: _shardCard('Shard 2', Icons.fingerprint)),
            Expanded(child: _shardCard('Shard 3', Icons.fingerprint)),
          ],
        ),
        const SizedBox(height: 16),
        ElevatedButton.icon(
          onPressed: () => setState(() => enrolled = true),
          icon: const Icon(Icons.how_to_reg),
          label: const Text('Enroll Biometric'),
        ),
        const SizedBox(height: 8),
        ElevatedButton.icon(
          onPressed: !enrolled
              ? null
              : () async {
                  setState(() => verified = null);
                  await Future.delayed(const Duration(milliseconds: 600));
                  setState(() => verified = true);
                  AppStateProvider.of(context).awardPoints(15, reason: 'Biometric verified', achievement: 'Bio Verified');
                },
          icon: const Icon(Icons.verified_user),
          label: const Text('Verify'),
        ),
        const SizedBox(height: 16),
        PageTransitionSwitcher(
          duration: const Duration(milliseconds: 300),
          child: _resultWidget(),
          transitionBuilder: (child, animation, secondaryAnimation) =>
              FadeThroughTransition(animation: animation, secondaryAnimation: secondaryAnimation, child: child),
        ),
      ],
    );
  }

  Widget _shardCard(String title, IconData icon) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Icon(icon),
            const SizedBox(height: 8),
            Text(title),
          ],
        ),
      ),
    );
  }

  Widget _resultWidget() {
    if (verified == null) return const SizedBox.shrink();
    final ok = verified == true;
    return Card(
      color: ok ? Colors.green[400] : Colors.red[400],
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(ok ? Icons.verified : Icons.error, color: Colors.white),
            const SizedBox(width: 8),
            Text(ok ? 'Verification: YES' : 'Verification: NO', style: const TextStyle(color: Colors.white)),
          ],
        ),
      ),
    );
  }
}


