import 'package:flutter/material.dart';
import '../state/app_state.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final appState = AppStateProvider.of(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: ListView(
        children: [
          SwitchListTile(
            title: const Text('Dark Mode'),
            value: appState.themeMode == ThemeMode.dark,
            onChanged: (_) => appState.toggleTheme(),
          ),
          SwitchListTile(
            title: const Text('Outage Mode'),
            value: appState.outageMode,
            onChanged: (_) => appState.toggleOutageMode(),
          ),
          ListTile(
            leading: const Icon(Icons.download),
            title: const Text('Export Public Profile'),
            subtitle: const Text('Mock DID + public key'),
            onTap: () {
              showDialog(
                context: context,
                builder: (_) => AlertDialog(
                  title: const Text('Public Profile'),
                  content: const SelectableText('DID: did:auravault:demo-user\nPublic Key: 04A1B2C3D4E5F6...'),
                  actions: [
                    TextButton(onPressed: () => Navigator.pop(context), child: const Text('Close')),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}


