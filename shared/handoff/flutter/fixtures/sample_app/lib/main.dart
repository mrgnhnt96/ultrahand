// The Lists screen of a small shopping-list app, built to fixtures/sample_app/spec.json with one
// planted mistake: the header title is bold (w700) where its type token says medium (w500).
// uh_measure.dart's test measures it; diff.mjs --measured should flag that and nothing else.
import 'package:flutter/material.dart';
import 'package:flutter/semantics.dart' show OrdinalSortKey;

void main() => runApp(const PantryApp());

/// The example theme (shared/theme/example.tokens.json) as a Flutter theme.
ThemeData pantryTheme(Brightness brightness) {
  final dark = brightness == Brightness.dark;
  Color c(int light, int dark_) => Color(dark ? dark_ : light);
  final scheme = ColorScheme.fromSeed(seedColor: const Color(0xFF8F3F26), brightness: brightness).copyWith(
    surface: c(0xFFFCF8F4, 0xFF16120F),
    onSurface: c(0xFF1F1A16, 0xFFEBE1D8),
    onSurfaceVariant: c(0xFF4C443E, 0xFFCFC5BC),
    outline: c(0xFF7D736B, 0xFF978D85),
    primary: c(0xFF8F3F26, 0xFFF2B8A2),
    onPrimary: c(0xFFFFFFFF, 0xFF4A2114),
  );
  const inter = 'Inter Tight';
  return ThemeData(
    colorScheme: scheme,
    scaffoldBackgroundColor: scheme.surface,
    textTheme: const TextTheme(
      titleLarge: TextStyle(fontFamily: 'Fraunces', fontSize: 20, fontWeight: FontWeight.w500, height: 28 / 20),
      bodyLarge: TextStyle(fontFamily: inter, fontSize: 16, fontWeight: FontWeight.w400, height: 24 / 16),
      bodyMedium: TextStyle(fontFamily: inter, fontSize: 14, fontWeight: FontWeight.w400, height: 20 / 14),
      labelLarge: TextStyle(fontFamily: inter, fontSize: 14, fontWeight: FontWeight.w500, height: 20.02 / 14),
    ),
  );
}

class PantryApp extends StatelessWidget {
  const PantryApp({super.key, this.themeMode = ThemeMode.light});

  final ThemeMode themeMode;

  @override
  Widget build(BuildContext context) => MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: pantryTheme(Brightness.light),
        darkTheme: pantryTheme(Brightness.dark),
        themeMode: themeMode,
        home: const ListsScreen(),
      );
}

/// Thirty lists, so the last rows and the New list button start out of view.
final lists = [
  for (var i = 0; i < 30; i++) ('List ${i + 1}', '${i + 2} items'),
];

class ListsScreen extends StatelessWidget {
  const ListsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final size = MediaQuery.sizeOf(context);
    final wide = size.width >= 600;
    final short = size.height < 480;

    // The header is pinned inside the scroll view, except on short screens where it scrolls away.
    final header = Semantics(
      identifier: 'lists.header',
      child: ColoredBox(
        color: theme.colorScheme.surface,
        child: SizedBox(
          height: 64,
          width: double.infinity,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Semantics(
                identifier: 'lists.header.lists',
                // The planted mistake: bold where the title type style is medium.
                child: Text('Lists', style: theme.textTheme.titleLarge!.copyWith(fontWeight: FontWeight.w700)),
              ),
            ),
          ),
        ),
      ),
    );

    final content = CustomScrollView(
      slivers: [
        if (short) SliverToBoxAdapter(child: header) else PinnedHeaderSliver(child: header),
        SliverToBoxAdapter(
          child: Semantics(
            identifier: 'lists.search',
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
              child: Semantics(
                identifier: 'lists.search.find',
                child: const TextField(
                  decoration: InputDecoration(
                    labelText: 'Search lists',
                    hintText: 'Find a list',
                    floatingLabelBehavior: FloatingLabelBehavior.always,
                  ),
                ),
              ),
            ),
          ),
        ),
        SliverSemantics(
          identifier: 'lists.your-lists',
          sliver: SliverMainAxisGroup(
            slivers: [
              SliverSemantics(
                identifier: 'lists.your-lists.list',
                sliver: SliverList.builder(
                  itemCount: lists.length,
                  itemBuilder: (context, i) => Semantics(
                    identifier: 'lists.your-lists.list.row',
                    child: ListTile(title: Text(lists[i].$1), subtitle: Text(lists[i].$2), onTap: () {}),
                  ),
                ),
              ),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Semantics(
                      identifier: 'lists.your-lists.new-list',
                      child: FilledButton(onPressed: () {}, child: const Text('New list')),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );

    // Tabs: a bottom bar on compact widths, a side rail from 600 up. A rail destination isn't a
    // widget, so only its icon carries the anchor; the measuring step takes the words from the
    // destination around it.
    Widget tabs;
    if (wide) {
      NavigationRailDestination item(String anchor, IconData icon, String label) => NavigationRailDestination(
            icon: Semantics(identifier: anchor, child: Icon(icon)),
            label: Text(label),
          );
      tabs = NavigationRail(
        selectedIndex: 0,
        labelType: NavigationRailLabelType.all,
        onDestinationSelected: (_) {},
        destinations: [
          item('lists.tabs.nav.lists', Icons.list_alt, 'Lists'),
          item('lists.tabs.nav.settings', Icons.settings_outlined, 'Settings'),
        ],
      );
    } else {
      tabs = NavigationBar(
        selectedIndex: 0,
        onDestinationSelected: (_) {},
        destinations: [
          Semantics(identifier: 'lists.tabs.nav.lists', child: const NavigationDestination(icon: Icon(Icons.list_alt), label: 'Lists')),
          Semantics(
            identifier: 'lists.tabs.nav.settings',
            child: const NavigationDestination(icon: Icon(Icons.settings_outlined), label: 'Settings'),
          ),
        ],
      );
    }
    tabs = Semantics(identifier: 'lists.tabs', child: Semantics(identifier: 'lists.tabs.nav', child: tabs));

    return Semantics(
      identifier: 'lists',
      child: Scaffold(
        // Beside a rail, the page is read before the rail, header first, as the spec orders them.
        body: SafeArea(
          child: wide
              ? Row(children: [
                  Semantics(container: true, sortKey: const OrdinalSortKey(1), child: tabs),
                  Expanded(child: Semantics(container: true, sortKey: const OrdinalSortKey(0), child: content)),
                ])
              : content,
        ),
        bottomNavigationBar: wide ? null : tabs,
      ),
    );
  }
}
