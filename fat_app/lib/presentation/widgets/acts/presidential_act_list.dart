import 'package:flutter/material.dart';
import '../../../data/models/presidential_act_model.dart';
import 'presidential_act_card.dart';

class PresidentialActList extends StatelessWidget {
  final List<PresidentialActModel> acts;
  final bool isLoading;
  final ScrollController scrollController;
  final VoidCallback onRefresh;

  const PresidentialActList({
    Key? key,
    required this.acts,
    required this.isLoading,
    required this.scrollController,
    required this.onRefresh,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    if (acts.isEmpty && !isLoading) {
      return const Center(
        child: Text('Aucun acte présidentiel trouvé'),
      );
    }

    return RefreshIndicator(
      onRefresh: () async {
        onRefresh();
      },
      child: ListView.builder(
        controller: scrollController,
        physics: const AlwaysScrollableScrollPhysics(),
        itemCount: acts.length + (isLoading ? 1 : 0),
        itemBuilder: (context, index) {
          if (index >= acts.length) {
            return const Padding(
              padding: EdgeInsets.all(16.0),
              child: Center(child: CircularProgressIndicator()),
            );
          }

          final act = acts[index];
          return PresidentialActCard(act: act);
        },
      ),
    );
  }
}
