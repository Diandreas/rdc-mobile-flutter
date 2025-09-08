import 'package:flutter/material.dart';
import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../blocs/acts/presidential_acts_bloc.dart';

class PresidentialActsScreen extends StatefulWidget {
  const PresidentialActsScreen({Key? key}) : super(key: key);

  @override
  ConsumerState<PresidentialActsScreen> createState() => _PresidentialActsScreenState();
}

class _PresidentialActsScreenState extends ConsumerState<PresidentialActsScreen> {
  final ScrollController _scrollController = ScrollController();
  final TextEditingController _searchController = TextEditingController();
  Timer? _debounce;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _searchController.dispose();
    _debounce?.cancel();
    super.dispose();
  }

  void _onScroll() {
    if (_scrollController.position.pixels >= _scrollController.position.maxScrollExtent * 0.8) {
      ref.read(presidentialActsProvider.notifier).loadMore();
    }
  }

  void _onSearchChanged(String query) {
    if (_debounce?.isActive ?? false) _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 500), () {
      ref.read(presidentialActsProvider.notifier).search(query);
    });
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(presidentialActsProvider);

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Actes du chef de l\'État',
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: Colors.red,
        elevation: 0,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: 'Rechercher un acte...',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: _searchController.text.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.clear),
                        onPressed: () {
                          _searchController.clear();
                          ref.read(presidentialActsProvider.notifier).clearFilters();
                        },
                      )
                    : null,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              onChanged: _onSearchChanged,
            ),
          ),
          // Catégories horizontales
          SizedBox(
            height: 50,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 8),
              children: [
                'Tous',
                'Décrets',
                'Ordonnances',
                'Arrêtés',
              ].map((category) => Padding(
                padding: const EdgeInsets.symmetric(horizontal: 4),
                child: FilterChip(
                  label: Text(category),
                  selected: state.selectedCategory == category,
                  onSelected: (selected) {
                    if (selected) {
                      ref.read(presidentialActsProvider.notifier)
                          .filterByCategory(category == 'Tous' ? '' : category);
                    }
                  },
                ),
              )).toList(),
            ),
          ),
          Expanded(
            child: state.error != null
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text('Erreur: ${state.error}'),
                        ElevatedButton(
                          onPressed: () => ref.read(presidentialActsProvider.notifier).loadInitialActs(),
                          child: const Text('Réessayer'),
                        ),
                      ],
                    ),
                  )
                : state.acts.isEmpty && !state.isLoading
                    ? const Center(child: Text('Aucun acte trouvé'))
                    : RefreshIndicator(
                        onRefresh: () => ref.read(presidentialActsProvider.notifier).loadInitialActs(),
                        child: ListView.builder(
                          controller: _scrollController,
                          itemCount: state.acts.length + (state.isLoading ? 1 : 0),
                          itemBuilder: (context, index) {
                            if (index >= state.acts.length) {
                              return const Center(
                                child: Padding(
                                  padding: EdgeInsets.all(8.0),
                                  child: CircularProgressIndicator(),
                                ),
                              );
                            }
                            final act = state.acts[index];
                            return ActListItem(act: act);
                          },
                        ),
                      ),
          ),
        ],
      ),
    );
  }
}

class ActListItem extends StatelessWidget {
  final PresidentialAct act;

  const ActListItem({Key? key, required this.act}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: ListTile(
        title: Text(
          act.title,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 4),
            Row(
              children: [
                const Icon(Icons.calendar_today, size: 16),
                const SizedBox(width: 4),
                Text(
                  act.date,
                  style: const TextStyle(
                    fontSize: 14,
                    color: Colors.grey,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 4),
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                  decoration: BoxDecoration(
                    color: Colors.blue.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    act.category,
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.blue[700],
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                  decoration: BoxDecoration(
                    color: _getStatusColor(act.status).withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    act.status,
                    style: TextStyle(
                      fontSize: 12,
                      color: _getStatusColor(act.status),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
        trailing: const Icon(Icons.arrow_forward_ios),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => ActDetailScreen(act: act),
            ),
          );
        },
      ),
    );
  }

  Color _getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'en vigueur':
        return Colors.green;
      case 'abrogé':
        return Colors.red;
      case 'en attente':
        return Colors.orange;
      default:
        return Colors.grey;
    }
  }
}

// Modèle de données pour un acte présidentiel
class PresidentialAct {
  final String title;
  final String date;
  final String content;

  PresidentialAct({
    required this.title,
    required this.date,
    required this.content,
  });
}

// Données d'exemple
final List<PresidentialAct> sampleActs = [
  PresidentialAct(
    title: 'Décret N°23-001 relatif à la nomination des ministres',
    date: '15 Janvier 2023',
    content: 'Contenu détaillé du décret...',
  ),
  PresidentialAct(
    title: 'Ordonnance N°23-002 portant organisation du gouvernement',
    date: '20 Janvier 2023',
    content: 'Contenu détaillé de l\'ordonnance...',
  ),
  // Ajoutez plus d'actes ici
];

// Écran de détail d'un acte
class ActDetailScreen extends StatelessWidget {
  final PresidentialAct act;

  const ActDetailScreen({Key? key, required this.act}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          act.title,
          style: const TextStyle(color: Colors.white),
        ),
        actions: [
          if (act.documentUrl != null)
            IconButton(
              icon: const Icon(Icons.file_download, color: Colors.white),
              onPressed: () {
                // TODO: Implement document download
              },
              tooltip: 'Télécharger le document',
            ),
          IconButton(
            icon: const Icon(Icons.share, color: Colors.white),
            onPressed: () {
              // TODO: Implement share functionality
            },
            tooltip: 'Partager',
          ),
        ],
        backgroundColor: Colors.red,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Icon(Icons.calendar_today, size: 20),
                        const SizedBox(width: 8),
                        Text(
                          act.date,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        const Icon(Icons.category, size: 20),
                        const SizedBox(width: 8),
                        Text(
                          act.category,
                          style: const TextStyle(
                            fontSize: 16,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        const Icon(Icons.gavel, size: 20),
                        const SizedBox(width: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: _getStatusColor(act.status).withOpacity(0.1),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            act.status,
                            style: TextStyle(
                              color: _getStatusColor(act.status),
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              'Contenu',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Text(
                  act.content,
                  style: const TextStyle(
                    fontSize: 16,
                    height: 1.5,
                  ),
                ),
              ),
            ),
            if (act.documentUrl != null) ...[
              const SizedBox(height: 20),
              Card(
                child: ListTile(
                  leading: const Icon(Icons.description),
                  title: const Text('Document officiel'),
                  subtitle: Text(
                    'Cliquez pour télécharger',
                    style: TextStyle(color: Colors.blue[700]),
                  ),
                  trailing: const Icon(Icons.download),
                  onTap: () {
                    // TODO: Implement document download
                  },
                ),
              ),
            ],
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // TODO: Implement share functionality
        },
        backgroundColor: Colors.red,
        child: const Icon(Icons.share),
      ),
    );
  }

  Color _getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'en vigueur':
        return Colors.green;
      case 'abrogé':
        return Colors.red;
      case 'en attente':
        return Colors.orange;
      default:
        return Colors.grey;
    }
  }
}
