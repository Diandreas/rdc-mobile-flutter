import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../data/models/presidential_act_model.dart';
import '../../blocs/acts/presidential_acts_bloc.dart';
import '../../widgets/search_bar.dart';

class PresidentialActsScreen extends StatefulWidget {
  const PresidentialActsScreen({Key? key}) : super(key: key);

  @override
  State<PresidentialActsScreen> createState() => _PresidentialActsScreenState();
}

class _PresidentialActsScreenState extends State<PresidentialActsScreen> {
  final ScrollController _scrollController = ScrollController();
  final TextEditingController _searchController = TextEditingController();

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
    context.read<PresidentialActsBloc>().add(SearchPresidentialActs(query));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Actes du chef de l\'État'),
        backgroundColor: Colors.red,
      ),
      body: BlocBuilder<PresidentialActsBloc, PresidentialActsState>(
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
                    onPressed: () {
                      context.read<PresidentialActsBloc>().add(
                            const LoadPresidentialActs(),
                          );
                    },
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

            return Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: TextField(
                    controller: _searchController,
                    decoration: const InputDecoration(
                      hintText: 'Rechercher...',
                      prefixIcon: Icon(Icons.search),
                      border: OutlineInputBorder(),
                    ),
                    onChanged: _onSearchChanged,
                  ),
                ),
                Expanded(
                  child: RefreshIndicator(
                    onRefresh: () async {
                      context
                          .read<PresidentialActsBloc>()
                          .add(RefreshPresidentialActs());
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
                        return PresidentialActTile(act: act);
                      },
                    ),
                  ),
                ),
              ],
            );
          }

          return const Center(child: CircularProgressIndicator());
        },
      ),
    );
  }
}

class PresidentialActTile extends StatelessWidget {
  final PresidentialActModel act;

  const PresidentialActTile({Key? key, required this.act}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      child: ExpansionTile(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              act.title,
              style: const TextStyle(
                fontSize: 16.0,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 4.0),
            Row(
              children: [
                Text(
                  'N° ${act.actNumber}',
                  style: const TextStyle(
                    fontSize: 14.0,
                    color: Colors.grey,
                  ),
                ),
                const Spacer(),
                Text(
                  DateFormat('dd/MM/yyyy').format(act.signatureDate),
                  style: const TextStyle(
                    fontSize: 14.0,
                    color: Colors.grey,
                  ),
                ),
              ],
            ),
          ],
        ),
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (act.description != null) ...[
                  Text(
                    act.description!,
                    style: const TextStyle(fontSize: 14.0),
                  ),
                  const SizedBox(height: 8.0),
                ],
                Text(
                  act.content,
                  style: const TextStyle(fontSize: 14.0),
                ),
                const SizedBox(height: 8.0),
                Text(
                  'Signé à ${act.signatureLocation}',
                  style: const TextStyle(
                    fontSize: 14.0,
                    fontStyle: FontStyle.italic,
                    color: Colors.grey,
                  ),
                ),
                Row(
                  children: [
                    Chip(
                      label: Text(act.actType),
                      backgroundColor: Colors.blue[100],
                    ),
                    const SizedBox(width: 8.0),
                    Chip(
                      label: Text(
                        act.isActive ? 'En vigueur' : 'Inactif',
                      ),
                      backgroundColor:
                          act.isActive ? Colors.green[100] : Colors.red[100],
                    ),
                  ],
                ),
                const SizedBox(height: 8.0),
                ElevatedButton.icon(
                  onPressed: act.documentUrl != null ? () => launch(act.documentUrl!) : null,
                  icon: const Icon(Icons.file_download),
                  label: const Text('Télécharger le document'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}