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
            _actsCounts = {};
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
        title: const Text(
          'Actes du Chef de l\'État',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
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
            Icon(
              Icons.error_outline,
              size: 64,
              color: AppColors.textLight(context),
            ),
            const SizedBox(height: 16),
            Text(
              'Erreur de chargement',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                color: AppColors.textSecondary(context),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              _error!,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: AppColors.textLight(context),
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            ElevatedButton.icon(
              onPressed: _loadActs,
              icon: const Icon(Icons.refresh),
              label: const Text('Réessayer'),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primaryBlue,
                foregroundColor: AppColors.pureWhite,
              ),
            ),
          ],
        ),
      );
    }

    return RefreshIndicator(
      onRefresh: _loadActs,
      color: AppColors.primaryBlue,
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // En-tête avec info du président
            _buildPresidentialInfo(),
            
            const SizedBox(height: 24),
            
            // Titre de section
            Text(
              'Types d\'actes',
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                color: AppColors.textPrimary(context),
                fontWeight: FontWeight.bold,
              ),
            ),
            
            const SizedBox(height: 16),
            
            if (_acts.isEmpty) 
              _buildEmptyState()
            else ...[
              // Grille des types d'actes
              _buildActTypesGrid(),
              
              const SizedBox(height: 24),
              
              // Titre des actes récents
              Text(
                'Actes récents',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  color: AppColors.textPrimary(context),
                  fontWeight: FontWeight.bold,
                ),
              ),
              
              const SizedBox(height: 16),
              
              // Liste des actes récents (5 premiers)
              ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: (_acts.length > 5 ? 5 : _acts.length),
                itemBuilder: (context, index) {
                  final act = _acts[index];
                  return _buildActCard(act);
                },
              ),
            ],
            
            const SizedBox(height: 24),
            
            // Section informations
            _buildInfoSection(),
            
            const SizedBox(height: 100),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.description_outlined,
            size: 64,
            color: AppColors.textLight(context),
          ),
          const SizedBox(height: 16),
          Text(
            'Aucun acte disponible',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
              color: AppColors.textSecondary(context),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Les actes du Chef de l\'État apparaîtront ici une fois publiés',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: AppColors.textLight(context),
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildActTypesGrid() {
    final actTypes = [
      {'type': ActType.decree, 'title': ActType.decree.label, 'icon': Icons.description, 'color': AppColors.primaryBlue},
      {'type': ActType.order, 'title': ActType.order.label, 'icon': Icons.gavel, 'color': AppColors.forestGreen},
      {'type': ActType.nomination, 'title': ActType.nomination.label, 'icon': Icons.person, 'color': AppColors.secondaryYellow},
      {'type': ActType.law, 'title': ActType.law.label, 'icon': Icons.balance, 'color': AppColors.accentRed},
      {'type': ActType.communication, 'title': ActType.communication.label, 'icon': Icons.message, 'color': AppColors.lightBlue},
      {'type': ActType.agreement, 'title': ActType.agreement.label, 'icon': Icons.handshake, 'color': AppColors.warning},
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 1.2,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
      ),
      itemCount: actTypes.length,
      itemBuilder: (context, index) {
        final actType = actTypes[index];
        final count = _actsCounts[(actType['type'] as ActType).value] ?? 0;
        
        return Card(
          elevation: 2,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          child: InkWell(
            onTap: () => _navigateToActsByType(actType['type'] as ActType, actType['title'] as String, actType['color'] as Color),
            borderRadius: BorderRadius.circular(12),
            child: Container(
              padding: const EdgeInsets.all(16),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: (actType['color'] as Color).withOpacity(0.1),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      actType['icon'] as IconData,
                      size: 24,
                      color: actType['color'] as Color,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    actType['title'] as String,
                    style: Theme.of(context).textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: AppColors.textPrimary(context),
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '$count acte${count > 1 ? 's' : ''}',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: AppColors.textSecondary(context),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildActCard(SocialLinkModel act) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: InkWell(
        onTap: () => _navigateToActDetail(act),
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // En-tête avec type et numéro
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: _getActTypeColor(act.actType).withOpacity(0.1),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Text(
                      act.actTypeDisplayName,
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: _getActTypeColor(act.actType),
                      ),
                    ),
                  ),
                  const Spacer(),
                  Text(
                    act.displayNumber,
                    style: TextStyle(
                      fontSize: 12,
                      color: AppColors.textLight(context),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
              
              const SizedBox(height: 12),
              
              // Titre de l'acte
              Text(
                act.title,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: AppColors.textPrimary(context),
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              
              const SizedBox(height: 8),
              
              // Description
              Text(
                act.description,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: AppColors.textSecondary(context),
                  height: 1.4,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              
              const SizedBox(height: 12),
              
              // Footer avec date et lieu
              Row(
                children: [
                  Icon(
                    Icons.calendar_today,
                    size: 14,
                    color: AppColors.textLight(context),
                  ),
                  const SizedBox(width: 4),
                  Text(
                    'Signé le ${act.signatureDate}',
                    style: TextStyle(
                      fontSize: 12,
                      color: AppColors.textLight(context),
                    ),
                  ),
                  const Spacer(),
                  Text(
                    act.signatureLocation,
                    style: TextStyle(
                      fontSize: 12,
                      color: AppColors.textLight(context),
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Color _getActTypeColor(String actType) {
    switch (actType) {
      case 'decret':
        return AppColors.primaryBlue;
      case 'arrete':
        return AppColors.forestGreen;
      case 'ordonnance':
        return AppColors.secondaryYellow;
      case 'decision':
        return AppColors.accentRed;
      case 'circulaire':
        return AppColors.lightBlue;
      case 'autre':
        return AppColors.warning;
      default:
        return AppColors.textSecondary(context);
    }
  }

  void _navigateToActsByType(ActType type, String title, Color color) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ActsByTypeScreen(
          type: type,
          title: title,
          color: color,
          actType: actType,
          title: title,
          color: _getActTypeColor(actType),
        ),
      ),
    );
  }

  void _navigateToActDetail(SocialLinkModel act) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ActDetailScreen(),
        settings: RouteSettings(arguments: act),
      ),
    );
  }

  Widget _buildPresidentialInfo() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AppColors.primaryBlue,
            AppColors.lightBlue,
          ],
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: AppColors.primaryBlue.withOpacity(0.3),
            blurRadius: 15,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        children: [
          // Icône présidentielle
          Container(
            padding: const EdgeInsets.all(16),
            decoration: const BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.account_balance,
              size: 40,
              color: AppColors.primaryBlue,
            ),
          ),
          
          const SizedBox(height: 16),
          
          // Nom du président
          Text(
            AppConstants.presidentName.toUpperCase(),
            style: const TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.bold,
              letterSpacing: 1.2,
            ),
            textAlign: TextAlign.center,
          ),
          
          const SizedBox(height: 8),
          
          Text(
            AppConstants.presidentTitle,
            style: const TextStyle(
              color: Colors.white70,
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
            textAlign: TextAlign.center,
          ),
          
          const SizedBox(height: 16),
          
          // Stats
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _buildStatItem('270', 'Actes totaux'),
              Container(
                width: 1,
                height: 30,
                color: Colors.white30,
              ),
              _buildStatItem('2025', 'Année en cours'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStatItem(String number, String label) {
    return Column(
      children: [
        Text(
          number,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(
          label,
          style: const TextStyle(
            color: Colors.white70,
            fontSize: 12,
          ),
        ),
      ],
    );
  }



  Widget _buildInfoSection() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.cardBackground(context),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: AppColors.primaryBlue.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: AppColors.infoColor(context).withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.info,
                  color: AppColors.infoColor(context),
                  size: 20,
                ),
              ),
              const SizedBox(width: 12),
              Text(
                'À propos des actes présidentiels',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  color: AppColors.textPrimary(context),
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          
          const SizedBox(height: 16),
          
          Text(
            'Les actes du Chef de l\'État sont des documents juridiques officiels signés par le Président de la République.',
            style: TextStyle(
              color: AppColors.textSecondary(context),
              fontSize: 14,
              height: 1.5,
            ),
          ),
          
          const SizedBox(height: 16),
          
          ElevatedButton.icon(
            onPressed: _showLegalInfo,
            icon: const Icon(Icons.library_books, size: 18),
            label: const Text('Cadre Légal'),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primaryBlue,
              foregroundColor: AppColors.pureWhite,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _showSearchDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Rechercher un acte'),
        content: const TextField(
          decoration: InputDecoration(
            hintText: 'Numéro, titre ou type d\'acte...', 
            border: OutlineInputBorder(),
            prefixIcon: Icon(Icons.search),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Annuler'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: const Text('Recherche en cours de développement'),
                  backgroundColor: AppColors.infoColor(context),
                ),
              );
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
        content: const SingleChildScrollView(
          child: Text(
            'Les actes présidentiels sont régis par :\n\n' 
            '• La Constitution de la République Centrafricaine\n' 
            '• Les lois organiques relatives aux pouvoirs présidentiels\n' 
            '• Les règlements intérieurs de la Présidence\n\n' 
            'Types d\'actes :\n'
            '• Décrets : Actes réglementaires du Président\n'
            '• Arrêtés : Décisions administratives\n'
            '• Ordonnances : Textes pris en Conseil des Ministres\n'
            '• Décisions : Actes individuels du Président\n'
            '• Circulaires : Instructions administratives',
            style: TextStyle(fontSize: 14, height: 1.5),
          ),
        ),
        actions: [
          ElevatedButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Fermer'),
          ),
        ],
      ),
    );
  }
}
