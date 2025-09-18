import 'package:flutter/material.dart';
import '../state/app_state.dart';
import '../widgets/outage_banner.dart';
import '../widgets/gamification_header.dart';
import 'tabs/identity_vault_screen.dart';
import 'tabs/reputation_hub_screen.dart';
import 'tabs/biometric_vault_screen.dart';
import 'tabs/verifier_screen.dart';
import 'settings_screen.dart';

class HomeShell extends StatefulWidget {
  const HomeShell({super.key});

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  int index = 0;

  final pages = const [
    IdentityVaultScreen(),
    ReputationHubScreen(),
    BiometricVaultScreen(),
    VerifierScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    final appState = AppStateProvider.of(context);
    return Scaffold(
      appBar: AppBar(
        title: const Text('Auravault'),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => const SettingsScreen()),
            ),
          )
        ],
      ),
      body: Column(
        children: [
          if (appState.outageMode) const OutageBanner(),
          const Padding(
            padding: EdgeInsets.fromLTRB(16, 8, 16, 0),
            child: GamificationHeader(),
          ),
          Expanded(
            child: IndexedStack(index: index, children: pages),
          ),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: index,
        onDestinationSelected: (i) => setState(() => index = i),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.lock_outline), label: 'Identity'),
          NavigationDestination(icon: Icon(Icons.people_alt_outlined), label: 'Reputation'),
          NavigationDestination(icon: Icon(Icons.fingerprint), label: 'Biometric'),
          NavigationDestination(icon: Icon(Icons.verified), label: 'Verifier'),
        ],
      ),
    );
  }
}


