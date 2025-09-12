import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dclass _PresidentialActTile extends StatelessWidget {
  final PresidentialActModel act;t';
import 'package:url_launcher/url_launcher.dart';
import '../../data/models/presidential_act_model.dart';
import '../blocs/acts/presidential_acts_bloc.dart';
import '../widgets/search_bar.dart';

class PresidentialActsScreen extends StatefulWidget {
  const PresidentialActsScreen({Key? key}) : super(key: key);

  @override
  State<PresidentialActsScreen> createState() => _PresidentialActsScreenState();
}

class _PresidentialActsScreenState extends State<PresidentialActsScreen> {
  final ScrollController _scrollController = ScrollController();
  final TextEditingController _searchController = TextEditingController();
  Timer? _debounce;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
    context.read<PresidentialActsBloc>().add(const LoadPresidentialActs());
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _searchController.dispose();
    _debounce?.cancel();
    super.dispose();
  }

  void _onScroll() {
    if (_isBottom) {
      context.read<PresidentialActsBloc>().add(LoadMorePresidentialActs());
    }
  }

  bool get _isBottom {
    if (!_scrollController.hasClients) return false;
    final maxScroll = _scrollController.position.maxScrollExtent;
    final currentScroll = _scrollController.offset;
    return currentScroll >= (maxScroll * 0.9);
  }

  void _onSearchChanged(String query) {
    if (_debounce?.isActive ?? false) _debounce!.cancel();
    _debounce = Timer(const Duration(milliseconds: 500), () {
      context.read<PresidentialActsBloc>().add(SearchPresidentialActs(query));
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Actes Présidentiels'),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: CustomSearchBar(
              controller: _searchController,
              onChanged: _onSearchChanged,
              hintText: 'Rechercher un acte présidentiel...',
            ),
          ),
          Expanded(
            child: BlocBuilder<PresidentialActsBloc, PresidentialActsState>(
              builder: (context, state) {
                if (state is PresidentialActsInitial) {
                  return const Center(child: CircularProgressIndicator());
                }

                if (state is PresidentialActsError) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(state.message),
                        ElevatedButton(
                          onPressed: () => context.read<PresidentialActsBloc>().add(
                            const LoadPresidentialActs(),
                          ),
                          child: const Text('Réessayer'),
                        ),
                      ],
                    ),
                  );
                }

                if (state is PresidentialActsLoaded) {
                  if (state.acts.isEmpty) {
                    return const Center(
                      child: Text('Aucun acte présidentiel trouvé'),
                    );
                  }

                  return RefreshIndicator(
                    onRefresh: () async {
                      context.read<PresidentialActsBloc>().add(RefreshPresidentialActs());
                    },
                    child: ListView.builder(
                      controller: _scrollController,
                      itemCount: state.acts.length + (state.hasReachedEnd ? 0 : 1),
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
                        return PresidentialActCard(act: act);
                      },
                    ),
                  );
                }

                return const Center(child: CircularProgressIndicator());
              },
            ),
          ),
        ],
      ),
    );
  }
}

class PresidentialActCard extends StatelessWidget {
  final PresidentialAct act;

  const PresidentialActCard({Key? key, required this.act}) : super(key: key);

  void _openDocument(BuildContext context) async {
    if (act.documentUrl != null) {
      final Uri url = Uri.parse(act.documentUrl!);
      if (await canLaunchUrl(url)) {
        await launchUrl(url);
      } else {
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Impossible d\'ouvrir le document'),
            ),
          );
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final formattedDate = DateFormat('dd/MM/yyyy').format(act.signatureDate);

    return Card(
      margin: const EdgeInsets.all(8.0),
      child: InkWell(
        onTap: () => _openDocument(context),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                act.title,
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 8.0),
              Row(
                children: [
                  Chip(
                    label: Text(act.actType),
                    backgroundColor: Theme.of(context).colorScheme.primary.withOpacity(0.1),
                  ),
                  const SizedBox(width: 8.0),
                  Text(
                    'Date de signature: $formattedDate',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ],
              ),
              const SizedBox(height: 4),
              Text(
                'Statut: ${act.isActive ? 'En vigueur' : 'Inactif'}',
                style: TextStyle(
                  color: Colors.grey[600],
                  fontSize: 14,
                ),
              ),
              if (act.content != null) ...[
                const SizedBox(height: 8.0),
                Text(
                  act.content!,
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
