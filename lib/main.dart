import 'package:flutter/material.dart';

void main() => runApp(const MaterialApp(
    debugShowCheckedModeBanner: false, home: Home()));

class Wall {
  final String name, category, url;
  Wall(this.name, this.category)
      : url = 'https://picsum.photos/seed/${name.replaceAll(' ', '')}/720/1280';
}

final walls = [
  Wall('Green Forest', 'Nature'),
  Wall('Blue Lake', 'Nature'),
  Wall('Red Car', 'Cars'),
  Wall('Sports Car', 'Cars'),
  Wall('Cartoon Hero', 'Characters'),
  Wall('Color Waves', 'Abstract'),
];

class Home extends StatefulWidget {
  const Home({super.key});
  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  String search = '';
  String selected = 'All';

  @override
  Widget build(BuildContext context) {
    final categories = ['All', ...walls.map((w) => w.category).toSet()];
    final list = walls.where((w) =>
        (selected == 'All' || w.category == selected) &&
        '${w.name} ${w.category}'
            .toLowerCase()
            .contains(search.toLowerCase())).toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Wallpapers')),
      body: Column(children: [
        Padding(
          padding: const EdgeInsets.all(12),
          child: TextField(
            decoration: const InputDecoration(
                hintText: 'Search',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder()),
            onChanged: (v) => setState(() => search = v),
          ),
        ),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(children: [
            for (final c in categories)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 4),
                child: ChoiceChip(
                  label: Text(c),
                  selected: selected == c,
                  onSelected: (_) => setState(() => selected = c),
                ),
              ),
          ]),
        ),
        Expanded(
          child: GridView.count(
            crossAxisCount: 2,
            childAspectRatio: 9 / 16,
            padding: const EdgeInsets.all(8),
            mainAxisSpacing: 8,
            crossAxisSpacing: 8,
            children: [
              for (final w in list)
                GestureDetector(
                  onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (_) => Scaffold(
                              appBar: AppBar(title: Text(w.name)),
                              body: Center(child: Image.network(w.url))))),
                  child: Image.network(w.url, fit: BoxFit.cover),
                ),
            ],
          ),
        ),
      ]),
    );
  }
}
