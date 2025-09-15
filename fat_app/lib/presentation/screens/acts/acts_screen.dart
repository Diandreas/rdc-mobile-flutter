import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:dio/dio.dart';
import '../../../core/constants/colors.dart';
import '../../../core/constants/app_constants.dart';
import '../../widgets/common/loading_widget.dart';
import '../../../data/services/social_links_service.dart';
import '../../../data/models/social_link_model.dart';
import '../../../core/constants/api_config.dart';
import 'acts_by_type_screen.dart';
import 'act_detail_screen.dart';

class ActsScreen extends StatefulWidget {
  const ActsScreen({Key? key}) : super(key: key);

  @override
  State<ActsScreen> createState() => _ActsScreenState();
}

class _ActsScreenState extends State<ActsScreen> {
  late SocialLinksService _socialLinksService;
  List<SocialLinkModel> _acts = [];
  Map<String, int> _actsCounts = {};
  bool _isLoading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    final dio = Dio();
    dio.options.baseUrl = ApiConfig.getCurrentBaseUrl();
    dio.options.connectTimeout = ApiConfig.connectionTimeout;
    dio.options.receiveTimeout = ApiConfig.receiveTimeout;
    dio.options.headers.addAll(ApiConfig.defaultHeaders);
    _socialLinksService = SocialLinksService(dio);
    _loadActs();
  }

  Future<void> _loadActs() async {
    setState(() {
      _isLoading = true;
      _error = null;
    });

    final actsResult = await _socialLinksService.getSocialLinks();
    final countsResult = await _socialLinksService.getActsCountByType();
    
    actsResult.fold(
      (error) => setState(() {
        _error = error;
        _isLoading = false;
      }),
      (acts) {
        countsResult.fold(
          (error) => setState(() {
            _acts = acts;
            _isLoading = false;
          }),
          (counts) => setState(() {
            _acts = acts;
            _actsCounts = counts;
            _isLoading = false;
          }),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background(context),
      appBar: AppBar(
        title: const Text("Actes du Chef de l'État"),
        backgroundColor: AppColors.primaryBlue,
        foregroundColor: AppColors.pureWhite,
        elevation: 0,
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: _showSearchDialog,
            style: IconButton.styleFrom(
              backgroundColor: Colors.white.withOpacity(0.1),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
          ),
          const SizedBox(width: 12),
        ],
      ),
      body: _buildContent(),
    );
  }

  Widget _buildContent() {
    if (_isLoading) {
      return const Center(child: LoadingWidget());
    }

    if (_error != null) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Erreur de chargement des données',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: _loadActs,
              child: const Text('Réessayer'),
            ),
          ],
        ),
      );
    }

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildPresidentialInfo(),
          const SizedBox(height: 24),
          _buildInfoSection(),
          const SizedBox(height: 32),
          _buildActTypesGrid(),
        ],
      ),
    );
  }

  Widget _buildPresidentialInfo() {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const CircleAvatar(
              radius: 50,
              backgroundImage: AssetImage('assets/images/president.jpg'),
            ),
            const SizedBox(height: 16),
            Text(
              "Président de la République",
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: AppColors.primaryBlue,
                  ),
            ),
            const SizedBox(height: 8),
            Text(
              "Fait à Bangui, le ${DateTime.now().day}/${DateTime.now().month}/${DateTime.now().year}",
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoSection() {
    return const Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(12)),
      ),
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Bienvenue sur la plateforme des actes présidentiels',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 12),
            Text(
              'Retrouvez ici tous les actes officiels du Président de la République, classés par catégorie pour une consultation facile et rapide.',
              style: TextStyle(fontSize: 14, height: 1.5),
            ),
            SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildStatItem('${DateTime.now().year - 2020}+', 'Années'),
                _buildStatItem('1000+', 'Actes'),
                _buildStatItem('10+', 'Catégories'),
              ],
            ),
          ],
        ),
      ),
    );
  }

  static Widget _buildStatItem(String number, String label) {
    return Column(
      children: [
        Text(
          number,
          style: const TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: AppColors.primaryBlue,
          ),
        ),
        Text(
          label,
          style: const TextStyle(fontSize: 12, color: Colors.grey),
        ),
      ],
    );
  }

  Widget _buildActTypesGrid() {
    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 2,
      crossAxisSpacing: 16,
      mainAxisSpacing: 16,
      childAspectRatio: 1.5,
      children: _acts
          .map((act) => _buildActCard(act))
          .toList(),
    );
  }

  Widget _buildActCard(SocialLinkModel act) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: InkWell(
        onTap: () => _navigateToActsByType(act.id.toString(), act.title),
        borderRadius: BorderRadius.circular(12),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              _getActIcon(act.id.toString()),
              size: 40,
              color: AppColors.primaryBlue,
            ),
            const SizedBox(height: 12),
            Text(
              act.title,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 14,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              '${_actsCounts[act.id.toString()] ?? 0} documents',
              style: const TextStyle(
                fontSize: 12,
                color: Colors.grey,
              ),
            ),
          ],
        ),
      ),
    );
  }

  IconData _getActIcon(String actType) {
    switch (actType) {
      case '1':
        return Icons.description; // Décrets
      case '2':
        return Icons.assignment; // Arrêtés
      case '3':
        return Icons.article; // Ordonnances
      case '4':
        return Icons.assignment_ind; // Décisions
      default:
        return Icons.description;
    }
  }

  void _navigateToActsByType(String actType, String title) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ActsByTypeScreen(
          actType: actType,
          title: title,
        ),
      ),
    );
  }

  void _navigateToActDetail(SocialLinkModel act) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ActDetailScreen(act: act),
      ),
    );
  }

  void _showSearchDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Rechercher un acte'),
        content: TextField(
          decoration: const InputDecoration(
            hintText: 'Tapez votre recherche...',
            border: OutlineInputBorder(),
          ),
          onChanged: (value) {
            // Implémentez la logique de recherche ici
          },
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Annuler'),
          ),
          ElevatedButton(
            onPressed: () {
              // Implémentez la logique de recherche ici
              Navigator.of(context).pop();
            },
            child: const Text('Rechercher'),
          ),
        ],
      ),
    );
  }

  void _showLegalInfo() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Cadre Légal'),
        content: SingleChildScrollView(
          child: Text(
            'Les actes présidentiels sont régis par :\n\n' 
            '• La Constitution de la République Centrafricaine\n' 
            '• Les lois organiques relatives aux pouvoirs présidentiels\n' 
            '• Les règlements intérieurs de la Présidence\n\n' 
            'Types d\'actes :\n'
            '• Décrets : Actes réglementaires du Président\n'
            '• Arrêtés : Décisions administratives\n'
            '• Ordonnances : Textes pris en Conseil des Ministres\n'
            '• Décisions : Actes individuels du Président',
            style: const TextStyle(fontSize: 16),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Fermer'),
          ),
        ],
      ),
    );
  }
}
