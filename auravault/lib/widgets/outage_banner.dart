import 'package:flutter/material.dart';

class OutageBanner extends StatelessWidget {
  const OutageBanner({super.key});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      width: double.infinity,
      color: scheme.error,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        children: [
          const Icon(Icons.report, color: Colors.white),
          const SizedBox(width: 8),
          const Expanded(
            child: Text(
              'Outage Mode: Live systems are down — demonstrating offline resilience',
              style: TextStyle(color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }
}


