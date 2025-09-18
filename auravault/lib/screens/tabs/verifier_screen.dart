import 'package:flutter/material.dart';
import '../../state/app_state.dart';

class VerifierScreen extends StatefulWidget {
  const VerifierScreen({super.key});

  @override
  State<VerifierScreen> createState() => _VerifierScreenState();
}

class _VerifierScreenState extends State<VerifierScreen> {
  String? scanned;
  bool? valid;

  void fakeScan() async {
    setState(() {
      scanned = null;
      valid = null;
    });
    await Future.delayed(const Duration(milliseconds: 400));
    const data = '{"proof":"age>=18"}';
    setState(() {
      scanned = data;
      valid = data.contains('proof');
    });
    if (valid == true) {
      AppStateProvider.of(context).awardPoints(20, reason: 'Verification success', achievement: 'Green Shield');
    }
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        ElevatedButton.icon(
          onPressed: fakeScan,
          icon: const Icon(Icons.qr_code_scanner),
          label: const Text('Scan Proof'),
        ),
        if (scanned != null) ...[
          const SizedBox(height: 16),
          Card(
            color: valid == true ? Colors.green[400] : Colors.red[400],
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(valid == true ? Icons.verified : Icons.error, color: Colors.white),
                  const SizedBox(width: 8),
                  Text(valid == true ? 'Green Shield: VALID' : 'Invalid Proof', style: const TextStyle(color: Colors.white)),
                ],
              ),
            ),
          ),
          const SizedBox(height: 8),
          SelectableText(scanned!),
        ],
      ],
    );
  }
}


