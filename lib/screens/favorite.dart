import 'package:flutter/material.dart';
import 'home.dart';
import 'detail.dart';

class FavoritePage extends StatefulWidget {
  final List<Country> favorites;
  const FavoritePage({super.key, required this.favorites});

  @override
  State<FavoritePage> createState() => _FavoritePageState();
}

class _FavoritePageState extends State<FavoritePage> {
  List<Country> displayedFavorites = [];
  String searchQuery = '';
  String sortOrder = 'A-Z';

  @override
  void initState() {
    super.initState();
    displayedFavorites = List.from(widget.favorites);
  }

  void updateFilters() {
    setState(() {
      displayedFavorites = widget.favorites
          .where((c) => c.name.toLowerCase().contains(searchQuery.toLowerCase()))
          .toList();

      displayedFavorites.sort((a, b) => sortOrder == 'A-Z'
          ? a.name.compareTo(b.name)
          : b.name.compareTo(a.name));
    });
  }

  void removeFavorite(Country country) {
    setState(() {
      widget.favorites.removeWhere((c) => c.name == country.name);
      updateFilters();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Favorite Countries"),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(60),
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    decoration: const InputDecoration(
                        hintText: 'Search favorite...',
                        prefixIcon: Icon(Icons.search),
                        border: OutlineInputBorder()),
                    onChanged: (val) {
                      searchQuery = val;
                      updateFilters();
                    },
                  ),
                ),
                const SizedBox(width: 8),
                DropdownButton<String>(
                  value: sortOrder,
                  items: const [
                    DropdownMenuItem(value: 'A-Z', child: Text('A-Z')),
                    DropdownMenuItem(value: 'Z-A', child: Text('Z-A')),
                  ],
                  onChanged: (val) {
                    if (val != null) {
                      sortOrder = val;
                      updateFilters();
                    }
                  },
                ),
              ],
            ),
          ),
        ),
      ),
      body: displayedFavorites.isEmpty
          ? const Center(child: Text("No favorites yet"))
          : ListView.builder(
              itemCount: displayedFavorites.length,
              itemBuilder: (context, i) {
                final country = displayedFavorites[i];
                return Card(
                  child: ListTile(
                    leading: country.flagsPng != null
                        ? Image.network(country.flagsPng!, width: 50)
                        : const SizedBox(width: 50),
                    title: Text(country.name),
                    subtitle: Text(country.region),
                    trailing: IconButton(
                      icon: const Icon(Icons.delete, color: Colors.red),
                      onPressed: () => removeFavorite(country),
                    ),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => DetailPage(country: country),
                        ),
                      );
                    },
                  ),
                );
              },
            ),
    );
  }
}
