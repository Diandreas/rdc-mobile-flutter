import 'package:flutter/material.dart';
import '../../../core/constants/colors.dart';
import '../../../core/constants/app_constants.dart';
import '../../widgets/common/loading_widget.dart';

class ActsScreen extends StatefulWidget {
  const ActsScreen({Key? key}) : super(key: key);

  @override
  State<ActsScreen> createState() => _ActsScreenState();
}

class _ActsScreenState extends State<ActsScreen> {
  final List<Map<String, dynamic>> _acts = [
    {
      'title': 'Décrets présidentiels',
      'description': 'Tous les décrets signés par le Président de la République',
      'icon': Icons.description,
      'color': AppColors.primaryBlue,
      'count': 45,
      'route': '/presidential-decrees',
    },
    {
      'title': 'Ordonnances',
      'description': 'Ordonnances présidentielles en vigueur',
      'icon': Icons.gavel,
      'color': AppColors.forestGreen,
      'count': 23,
      'route': '/presidential-orders',
    },
    {
      'title': 'Nominations',
      'description': 'Nominations officielles aux postes gouvernementaux',
      'icon': Icons.person_add,
      'color': AppColors.secondaryYellow,
      'count': 67,
      'route': '/nominations',
    },
    {
      'title': 'Lois promulguées',
      'description': 'Lois adoptées et promulguées par le Chef de l\'État',
      'icon': Icons.balance,
      'color': AppColors.accentRed,
      'count': 34,
      'route': '/laws',
    },
    {
      'title': 'Communiqués officiels',
      'description': 'Communications officielles de la Présidence',
      'icon': Icons.campaign,
      'color': AppColors.lightBlue,
      'count': 89,
      'route': '/official-communications',
    },
    {
      'title': 'Accords internationaux',
      'description': 'Traités et accords signés avec d\'autres pays',
      'icon': Icons.public,
      'color': AppColors.success,
      'count': 12,
      'route': '/international-agreements',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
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
              backgroundColor: Colors.white.withValues(alpha: 0.1),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
          ),
          const SizedBox(width: 12),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // En-tête avec info du président
            _buildPresidentialInfo(),
            
            const SizedBox(height: 24),
            
            // Titre de section
            Text(
              'Catégories d\'actes',
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                color: AppColors.textPrimary,
                fontWeight: FontWeight.bold,
              ),
            ),
            
            const SizedBox(height: 16),
            
            // Grille des actes
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 0.9,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
              ),
              itemCount: _acts.length,
              itemBuilder: (context, index) {
                final act = _acts[index];
                return _buildActCard(context, act);
              },
            ),
            
            const SizedBox(height: 24),
            
            // Section informations
            _buildInfoSection(),
            
            const SizedBox(height: 100),
          ],
        ),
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
            color: AppColors.primaryBlue.withValues(alpha: 0.3),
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

  Widget _buildActCard(BuildContext context, Map<String, dynamic> act) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () => _navigateToActCategory(act),
        borderRadius: BorderRadius.circular(16),
        child: Container(
          decoration: BoxDecoration(
            color: AppColors.cardBackground,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: act['color'].withValues(alpha: 0.2),
                blurRadius: 12,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Icône avec badge de count
              Stack(
                children: [
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: act['color'].withValues(alpha: 0.1),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      act['icon'],
                      size: 32,
                      color: act['color'],
                    ),
                  ),
                  Positioned(
                    top: 0,
                    right: 0,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                      decoration: BoxDecoration(
                        color: act['color'],
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(
                        '${act['count']}',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              
              const SizedBox(height: 16),
              
              // Titre
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: Text(
                  act['title'],
                  style: const TextStyle(
                    color: AppColors.textPrimary,
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    height: 1.2,
                  ),
                  textAlign: TextAlign.center,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              
              const SizedBox(height: 8),
              
              // Description
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: Text(
                  act['description'],
                  style: const TextStyle(
                    color: AppColors.textLight,
                    fontSize: 11,
                    height: 1.3,
                  ),
                  textAlign: TextAlign.center,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInfoSection() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: AppColors.primaryBlue.withValues(alpha: 0.1),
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
                  color: AppColors.info.withValues(alpha: 0.1),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.info,
                  color: AppColors.info,
                  size: 20,
                ),
              ),
              const SizedBox(width: 12),
              Text(
                'À propos des actes présidentiels',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  color: AppColors.textPrimary,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          
          const SizedBox(height: 16),
          
          Text(
            'Les actes du Chef de l\'État sont des documents officiels qui ont force de loi. '
            'Ils comprennent les décrets, ordonnances, nominations et autres décisions '
            'présidentielles qui régissent la vie administrative et politique du pays.',
            style: const TextStyle(
              color: AppColors.textSecondary,
              fontSize: 14,
              height: 1.5,
            ),
          ),
          
          const SizedBox(height: 16),
          
          ElevatedButton.icon(
            onPressed: _showLegalInfo,
            icon: const Icon(Icons.library_books, size: 18),
            label: const Text('Cadre légal'),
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

  void _navigateToActCategory(Map<String, dynamic> act) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${act['title']} - Fonctionnalité en cours de développement'),
        backgroundColor: AppColors.warning,
        action: SnackBarAction(
          label: 'OK',
          textColor: Colors.white,
          onPressed: () {},
        ),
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
            hintText: 'Entrez votre recherche...',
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
                const SnackBar(
                  content: Text('Recherche en cours de développement'),
                  backgroundColor: AppColors.info,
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
        title: const Text('Cadre légal'),
        content: const SingleChildScrollView(
          child: Text(
            'Les actes présidentiels sont régis par :\n\n'
            '• La Constitution de la République Centrafricaine\n'
            '• Les lois organiques relatives aux pouvoirs présidentiels\n'
            '• Les règlements intérieurs de la Présidence\n\n'
            'Tous les actes sont publiés au Journal Officiel pour être opposables aux tiers.',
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
