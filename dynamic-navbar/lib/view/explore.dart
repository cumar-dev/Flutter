import 'package:flutter/material.dart';

class _ExploreItem {
  final String title;
  final String subtitle;
  final String category;
  final IconData icon;

  const _ExploreItem(this.title, this.subtitle, this.category, this.icon);
}

const _categories = ['All', 'Design', 'Travel', 'Food', 'Tech'];

const _items = <_ExploreItem>[
  _ExploreItem('UI Inspiration', '124 ideas', 'Design', Icons.palette_outlined),
  _ExploreItem('Color Palettes', '86 sets', 'Design', Icons.color_lens_outlined),
  _ExploreItem('Weekend Trips', '32 places', 'Travel', Icons.landscape_outlined),
  _ExploreItem('City Guides', '18 cities', 'Travel', Icons.location_city_outlined),
  _ExploreItem('Quick Recipes', '210 meals', 'Food', Icons.ramen_dining_outlined),
  _ExploreItem('Coffee Spots', '47 cafes', 'Food', Icons.local_cafe_outlined),
  _ExploreItem('Dev Tools', '63 tools', 'Tech', Icons.code_rounded),
  _ExploreItem('Gadgets', '91 picks', 'Tech', Icons.devices_other_outlined),
];

class Explore extends StatefulWidget {
  const Explore({super.key});

  @override
  State<Explore> createState() => _ExploreState();
}

class _ExploreState extends State<Explore> {
  String _query = '';
  String _category = 'All';

  List<_ExploreItem> get _filtered {
    final q = _query.trim().toLowerCase();
    return _items.where((item) {
      final matchesCategory = _category == 'All' || item.category == _category;
      final matchesQuery = q.isEmpty ||
          item.title.toLowerCase().contains(q) ||
          item.subtitle.toLowerCase().contains(q);
      return matchesCategory && matchesQuery;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    final items = _filtered;

    // Rotating tonal colors so the grid feels varied but stays on-theme.
    final tones = <(Color, Color)>[
      (scheme.primaryContainer, scheme.onPrimaryContainer),
      (scheme.secondaryContainer, scheme.onSecondaryContainer),
      (scheme.tertiaryContainer, scheme.onTertiaryContainer),
    ];

    return CustomScrollView(
      slivers: [
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Find something new',
                  style:
                      text.headlineSmall?.copyWith(fontWeight: FontWeight.w800),
                ),
                const SizedBox(height: 14),
                TextField(
                  onChanged: (v) => setState(() => _query = v),
                  decoration: const InputDecoration(
                    hintText: 'Search topics, places, tools...',
                    prefixIcon: Icon(Icons.search_rounded),
                  ),
                ),
                const SizedBox(height: 16),
                SizedBox(
                  height: 40,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: _categories.length,
                    separatorBuilder: (_, __) => const SizedBox(width: 8),
                    itemBuilder: (context, i) {
                      final c = _categories[i];
                      return ChoiceChip(
                        label: Text(c),
                        selected: _category == c,
                        onSelected: (_) => setState(() => _category = c),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
        if (items.isEmpty)
          SliverFillRemaining(
            hasScrollBody: false,
            child: Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.search_off_rounded,
                      size: 56, color: scheme.onSurfaceVariant),
                  const SizedBox(height: 12),
                  Text('No results found', style: text.titleMedium),
                  const SizedBox(height: 4),
                  Text(
                    'Try a different keyword or category',
                    style: text.bodyMedium
                        ?.copyWith(color: scheme.onSurfaceVariant),
                  ),
                ],
              ),
            ),
          )
        else
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
            sliver: SliverGrid.builder(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 14,
                crossAxisSpacing: 14,
                childAspectRatio: 0.95,
              ),
              itemCount: items.length,
              itemBuilder: (context, i) {
                final item = items[i];
                final tone = tones[i % tones.length];
                return _ExploreCard(
                  item: item,
                  background: tone.$1,
                  foreground: tone.$2,
                );
              },
            ),
          ),
      ],
    );
  }
}

class _ExploreCard extends StatelessWidget {
  const _ExploreCard({
    required this.item,
    required this.background,
    required this.foreground,
  });

  final _ExploreItem item;
  final Color background;
  final Color foreground;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;

    return Card(
      child: InkWell(
        onTap: () {},
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Container(
                width: double.infinity,
                color: background,
                child: Icon(item.icon, size: 44, color: foreground),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: text.titleSmall?.copyWith(fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    item.subtitle,
                    style: text.bodySmall
                        ?.copyWith(color: scheme.onSurfaceVariant),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
