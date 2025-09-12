import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../blocs/acts/presidential_acts_bloc.dart';
import '../../widgets/acts/presidential_act_card.dart';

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
      context.read<PresidentialActsBloc>().add(const LoadMorePresidentialActs());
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

  Widget _buildBody(PresidentialActsState state) {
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
              onPressed: () => context.read<PresidentialActsBloc>().add(const LoadPresidentialActs()),
              child: const Text('Réessayer'),
            ),
          ],
        ),
      );
    }

    if (state is PresidentialActsLoaded) {
      if (state.acts.isEmpty) {
        return const Center(child: Text('Aucun acte présidentiel trouvé'));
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
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PresidentialActsBloc, PresidentialActsState>(
      builder: (context, state) {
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
                  decoration: const InputDecoration(
                    hintText: 'Rechercher...',
                    prefixIcon: Icon(Icons.search),
                    border: OutlineInputBorder(),
                  ),
                  onChanged: _onSearchChanged,
                ),
              ),
              Expanded(
                child: _buildBody(state),
              ),
            ],
          ),
        );
      },
    );
  }
}
