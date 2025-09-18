import 'package:animations/animations.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../state/app_state.dart';
import '../widgets/judge_mode_overlay.dart';
import '../widgets/outage_banner.dart';

class StoryScreen extends StatefulWidget {
  const StoryScreen({super.key});

  @override
  State<StoryScreen> createState() => _StoryScreenState();
}

class _StoryScreenState extends State<StoryScreen> {
  int step = 0;

  void next() {
    setState(() {
      if (step < 3) {
        step++;
      } else {
        if (mounted) {
          AppStateProvider.of(context).completeStory();
          context.go('/home');
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final appState = AppStateProvider.of(context);
    final items = <Widget>[
      _buildBanner(context, 'National ID System: DOWN'),
      _buildCard(context, Icons.lock, 'User opens Auravault'),
      _buildCard(context, Icons.qr_code, 'Generates proof → QR shown'),
      _buildCard(context, Icons.verified, 'Verifier scans QR offline → Green Shield ✅'),
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Auravault Demo Story')),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => showJudgeMode(context),
        label: const Text('Judge Mode'),
        icon: const Icon(Icons.info_outline),
      ),
      body: SafeArea(
        child: Column(
          children: [
            if (appState.outageMode) const OutageBanner(),
            Expanded(
              child: PageTransitionSwitcher(
                duration: const Duration(milliseconds: 400),
                transitionBuilder: (child, animation, secondaryAnimation) =>
                    SharedAxisTransition(transitionType: SharedAxisTransitionType.horizontal, animation: animation, secondaryAnimation: secondaryAnimation, child: child),
                child: Center(key: ValueKey(step), child: items[step]),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: next,
                  icon: Icon(step < 3 ? Icons.arrow_forward : Icons.home),
                  label: Text(step < 3 ? 'Next' : 'Enter App'),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBanner(BuildContext context, String title) {
    final scheme = Theme.of(context).colorScheme;
    return Card(
      color: scheme.errorContainer,
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.warning_amber_rounded, color: scheme.onErrorContainer),
            const SizedBox(width: 12),
            Text(title, style: Theme.of(context).textTheme.titleLarge?.copyWith(color: scheme.onErrorContainer)),
          ],
        ),
      ),
    );
  }

  Widget _buildCard(BuildContext context, IconData icon, String title) {
    final scheme = Theme.of(context).colorScheme;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 56, color: scheme.primary),
            const SizedBox(height: 12),
            Text(title, textAlign: TextAlign.center, style: Theme.of(context).textTheme.headlineSmall),
          ],
        ),
      ),
    );
  }
}


