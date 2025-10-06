import 'package:flutter/material.dart';
import 'dart:convert';
import 'dart:io';
import 'detail.dart';

class Country {
  final String name;
  final String region;
  final String? capital;
  final int population;
  final String? flagsPng;
  final List<String>? languages;
  final List<String>? currencies;

  Country({
    required this.name,
    required this.region,
    required this.population,
    this.capital,
    this.flagsPng,
    this.languages,
    this.currencies,
  });

  factory Country.fromJson(Map<String, dynamic> json) {
    List<String>? langs;
    if (json['languages'] != null) {
      langs = (json['languages'] as List)
          .map((l) => l['name'].toString())
          .toList();
    }

    List<String>? cur;
    if (json['currencies'] != null) {
      cur = (json['currencies'] as List)
          .map((c) => c['name'].toString())
          .toList();
    }

    return Country(
      name: json['name'] ?? 'N/A',
      region: json['region'] ?? 'N/A',
      population: json['population'] ?? 0,
      capital: json['capital'],
      flagsPng: json['flags'] != null ? json['flags']['png'] : null,
      languages: langs,
      currencies: cur,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Country && runtimeType == other.runtimeType && name == other.name;

  @override
  int get hashCode => name.hashCode;
}

class HomePageWrapper extends StatefulWidget {
  final List<Country> favorites;
  const HomePageWrapper({super.key, required this.favorites});

  @override
  State<HomePageWrapper> createState() => _HomePageWrapperState();
}

class _HomePageWrapperState extends State<HomePageWrapper> {
  List<Country> countries = [];
  List<Country> filteredCountries = [];
  String searchQuery = '';
  String sortOrder = 'A-Z';
  String continentFilter = 'All';

  final List<String> continents = [
    'All', 'Africa', 'Americas', 'Asia', 'Europe', 'Oceania'
  ];

  @override
  void initState() {
    super.initState();
    fetchCountries();
  }

  Future<void> fetchCountries() async {
    try {
      final uri = Uri.parse('https://www.apicountries.com/countries');
      final request = await HttpClient().getUrl(uri);
      final response = await request.close();

      if (response.statusCode == 200) {
        final respBody = await response.transform(utf8.decoder).join();
        final List<dynamic> jsonData = jsonDecode(respBody);
        countries = jsonData.map((j) => Country.fromJson(j)).toList();
        filteredCountries = List.from(countries);
        setState(() {});
      }
    } catch (e) {
      debugPrint('Error fetching countries: $e');
    }
  }

  void toggleFavorite(Country country) {
    setState(() {
      if (!widget.favorites.contains(country)) {
        widget.favorites.add(country);
      }
    });
  }

  void updateFilters() {
    filteredCountries = countries
        .where((c) =>
            c.name.toLowerCase().contains(searchQuery.toLowerCase()) &&
            (continentFilter == 'All' || c.region == continentFilter))
        .toList();

    filteredCountries.sort((a, b) => sortOrder == 'A-Z'
        ? a.name.compareTo(b.name)
        : b.name.compareTo(a.name));

    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Countries'),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(110),
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              children: [
                TextField(
                  decoration: const InputDecoration(
                    hintText: 'Search country...',
                    prefixIcon: Icon(Icons.search),
                    border: OutlineInputBorder(),
                  ),
                  onChanged: (val) {
                    searchQuery = val;
                    updateFilters();
                  },
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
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
                    const SizedBox(width: 20),
                    DropdownButton<String>(
                      value: continentFilter,
                      items: continents
                          .map((c) => DropdownMenuItem(value: c, child: Text(c)))
                          .toList(),
                      onChanged: (val) {
                        if (val != null) {
                          continentFilter = val;
                          updateFilters();
                        }
                      },
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
      body: countries.isEmpty
          ? const Center(child: CircularProgressIndicator())
          : ListView.builder(
              itemCount: filteredCountries.length,
              itemBuilder: (context, i) {
                final country = filteredCountries[i];
                final isFavorite = widget.favorites.contains(country);
                return Card(
                  child: ListTile(
                    leading: country.flagsPng != null
                        ? Image.network(country.flagsPng!, width: 50)
                        : const SizedBox(width: 50),
                    title: Text(country.name),
                    subtitle: Text(country.region),
                    trailing: IconButton(
                      icon: Icon(
                        isFavorite ? Icons.favorite : Icons.favorite_border,
                        color: isFavorite ? Colors.red : null,
                      ),
                      onPressed: () => toggleFavorite(country),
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
