import 'package:flutter/material.dart';

class SpeechFilterDialog extends StatefulWidget {
  final String? currentSearch;
  final String? currentYear;
  final String? currentLocation;
  final bool? currentFeatured;
  final List<String> availableYears;
  final List<String> availableLocations;

  const SpeechFilterDialog({
    super.key,
    this.currentSearch,
    this.currentYear,
    this.currentLocation,
    this.currentFeatured,
    this.availableYears = const [],
    this.availableLocations = const [],
  });

  @override
  State<SpeechFilterDialog> createState() => _SpeechFilterDialogState();
}

class _SpeechFilterDialogState extends State<SpeechFilterDialog> {
  late TextEditingController _searchController;
  String? _selectedYear;
  String? _selectedLocation;
  bool? _featuredOnly;

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController(text: widget.currentSearch ?? '');
    _selectedYear = widget.currentYear;
    _selectedLocation = widget.currentLocation;
    _featuredOnly = widget.currentFeatured;
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Rechercher et filtrer'),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Champ de recherche
            TextField(
              controller: _searchController,
              decoration: const InputDecoration(
                labelText: 'Rechercher',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            
            // Filtre par année
            DropdownButtonFormField<String>(
              value: _selectedYear,
              decoration: const InputDecoration(
                labelText: 'Année',
                border: OutlineInputBorder(),
              ),
              items: [
                const DropdownMenuItem(
                  value: null,
                  child: Text('Toutes les années'),
                ),
                ...widget.availableYears.map((year) {
                  return DropdownMenuItem(
                    value: year,
                    child: Text(year),
                  );
                }).toList(),
              ],
              onChanged: (value) {
                setState(() {
                  _selectedYear = value;
                });
              },
            ),
            const SizedBox(height: 16),
            
            // Filtre par lieu
            DropdownButtonFormField<String>(
              value: _selectedLocation,
              decoration: const InputDecoration(
                labelText: 'Lieu',
                border: OutlineInputBorder(),
              ),
              items: [
                const DropdownMenuItem(
                  value: null,
                  child: Text('Tous les lieux'),
                ),
                ...widget.availableLocations.map((location) {
                  return DropdownMenuItem(
                    value: location,
                    child: Text(location),
                  );
                }).toList(),
              ],
              onChanged: (value) {
                setState(() {
                  _selectedLocation = value;
                });
              },
            ),
            const SizedBox(height: 16),
            
            // Filtre pour les discours à la une
            SwitchListTile(
              title: const Text('À la une uniquement'),
              value: _featuredOnly ?? false,
              onChanged: (value) {
                setState(() {
                  _featuredOnly = value;
                });
              },
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context, null),
          child: const Text('Annuler'),
        ),
        TextButton(
          onPressed: () {
            Navigator.pop(context, {
              'search': _searchController.text.trim().isNotEmpty ? _searchController.text.trim() : null,
              'year': _selectedYear,
              'location': _selectedLocation,
              'featured': _featuredOnly,
            });
          },
          child: const Text('Appliquer'),
        ),
      ],
    );
  }
}
