import 'package:flutter/material.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
      children: [
        // ---------- Hero card ----------
        _HeroCard(scheme: scheme, text: text),
        const SizedBox(height: 28),

        // ---------- Quick actions ----------
        Text('Quick actions',
            style: text.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
        const SizedBox(height: 14),
        const Row(
          children: [
            Expanded(child: _QuickAction(icon: Icons.add_rounded, label: 'New')),
            SizedBox(width: 12),
            Expanded(
                child: _QuickAction(
                    icon: Icons.bookmark_outline_rounded, label: 'Saved')),
            SizedBox(width: 12),
            Expanded(
                child: _QuickAction(
                    icon: Icons.insights_rounded, label: 'Stats')),
            SizedBox(width: 12),
            Expanded(
                child:
                    _QuickAction(icon: Icons.share_outlined, label: 'Share')),
          ],
        ),
        const SizedBox(height: 28),

        // ---------- Recent activity ----------
        Row(
          children: [
            Expanded(
              child: Text('Recent activity',
                  style:
                      text.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
            ),
            TextButton(onPressed: () {}, child: const Text('See all')),
          ],
        ),
        const SizedBox(height: 6),
        Card(
          child: Column(
            children: const [
              _ActivityTile(
                icon: Icons.check_circle_outline_rounded,
                title: 'Profile completed',
                subtitle: 'Your profile is ready to go',
                time: '2m',
              ),
              Divider(),
              _ActivityTile(
                icon: Icons.favorite_border_rounded,
                title: 'New favorite added',
                subtitle: 'You saved "Modern Interiors"',
                time: '1h',
              ),
              Divider(),
              _ActivityTile(
                icon: Icons.notifications_none_rounded,
                title: 'Weekly summary',
                subtitle: 'See how your week went',
                time: 'Yesterday',
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _HeroCard extends StatelessWidget {
  const _HeroCard({required this.scheme, required this.text});

  final ColorScheme scheme;
  final TextTheme text;

  @override
  Widget build(BuildContext context) {
    final end = Color.lerp(scheme.primary, scheme.tertiary, 0.65)!;

    return Container(
      padding: const EdgeInsets.all(24),
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(28),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [scheme.primary, end],
        ),
        boxShadow: [
          BoxShadow(
            color: scheme.primary.withValues(alpha: 0.30),
            blurRadius: 24,
            offset: const Offset(0, 12),
          ),
        ],
      ),
      child: Stack(
        children: [
          Positioned(
            right: -40,
            top: -50,
            child: _Bubble(size: 140, color: scheme.onPrimary),
          ),
          Positioned(
            right: 30,
            bottom: -60,
            child: _Bubble(size: 110, color: scheme.onPrimary),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: scheme.onPrimary.withValues(alpha: 0.18),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  'Welcome back',
                  style: text.labelMedium?.copyWith(
                    color: scheme.onPrimary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Text(
                'Make today\ncount.',
                style: text.headlineMedium?.copyWith(
                  color: scheme.onPrimary,
                  fontWeight: FontWeight.w800,
                  height: 1.15,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                'Pick up where you left off or start something new.',
                style: text.bodyMedium?.copyWith(
                  color: scheme.onPrimary.withValues(alpha: 0.85),
                ),
              ),
              const SizedBox(height: 20),
              FilledButton.icon(
                onPressed: () {},
                style: FilledButton.styleFrom(
                  backgroundColor: scheme.onPrimary,
                  foregroundColor: scheme.primary,
                ),
                icon: const Icon(Icons.arrow_forward_rounded, size: 20),
                label: const Text('Get started'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _Bubble extends StatelessWidget {
  const _Bubble({required this.size, required this.color});

  final double size;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: color.withValues(alpha: 0.10),
      ),
    );
  }
}

class _QuickAction extends StatelessWidget {
  const _QuickAction({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Column(
      children: [
        Material(
          color: scheme.primaryContainer,
          borderRadius: BorderRadius.circular(18),
          child: InkWell(
            borderRadius: BorderRadius.circular(18),
            onTap: () {},
            child: SizedBox(
              height: 62,
              width: double.infinity,
              child: Icon(icon, color: scheme.onPrimaryContainer, size: 26),
            ),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          label,
          style: Theme.of(context)
              .textTheme
              .labelMedium
              ?.copyWith(fontWeight: FontWeight.w600),
        ),
      ],
    );
  }
}

class _ActivityTile extends StatelessWidget {
  const _ActivityTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.time,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final String time;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      leading: CircleAvatar(
        backgroundColor: scheme.primaryContainer,
        foregroundColor: scheme.onPrimaryContainer,
        child: Icon(icon, size: 22),
      ),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
      subtitle: Text(subtitle),
      trailing: Text(
        time,
        style: Theme.of(context)
            .textTheme
            .labelSmall
            ?.copyWith(color: scheme.onSurfaceVariant),
      ),
    );
  }
}
