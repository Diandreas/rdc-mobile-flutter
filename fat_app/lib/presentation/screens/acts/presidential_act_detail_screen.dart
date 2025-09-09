import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../../core/constants/colors.dart';
import '../../../data/models/presidential_act_model.dart';
import '../../../core/utils/date_utils.dart';
import '../../widgets/common/loading_widget.dart';

class PresidentialActDetailScreen extends StatefulWidget {
  final PresidentialActModel act;
  final Color primaryColor;

  const PresidentialActDetailScreen({
    Key? key,
    required this.act,
    required this.primaryColor,
  }) : super(key: key);

  @override
  State<PresidentialActDetailScreen> createState() => _PresidentialActDetailScreenState();
}

class _PresidentialActDetailScreenState extends State<PresidentialActDetailScreen> 
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  bool _isBookmarked = false;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background(context),
      body: CustomScrollView(
        slivers: [
          _buildSliverAppBar(),
          SliverToBoxAdapter(
            child: Column(
              children: [
                _buildActHeader(),
                _buildTabBar(),
                _buildTabContent(),
              ],
            ),
          ),
        ],
      ),
      floatingActionButton: _buildFloatingActionButton(),
    );
  }

  Widget _buildSliverAppBar() {
    return SliverAppBar(
      expandedHeight: 200,
      floating: false,
      pinned: true,
      backgroundColor: widget.primaryColor,
      foregroundColor: AppColors.pureWhite,
      flexibleSpace: FlexibleSpaceBar(
        title: Text(
          _getTypeLabel(),
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
        background: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                widget.primaryColor,
                widget.primaryColor.withOpacity(0.8),
              ],
            ),
          ),
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const SizedBox(height: 40),
                Icon(
                  _getTypeIcon(),
                  size: 60,
                  color: AppColors.pureWhite.withOpacity(0.9),
                ),
                const SizedBox(height: 8),
                Text(
                  widget.act.number,
                  style: const TextStyle(
                    color: AppColors.pureWhite,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      actions: [
        IconButton(
          icon: Icon(_isBookmarked ? Icons.bookmark : Icons.bookmark_border),
          onPressed: _toggleBookmark,
        ),
        IconButton(
          icon: const Icon(Icons.share),
          onPressed: _shareAct,
        ),
      ],
    );
  }

  Widget _buildActHeader() {
    return Container(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Status and category badges
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: _getStatusColor().withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: _getStatusColor().withOpacity(0.3),
                  ),
                ),
                child: Text(
                  _getStatusLabel(),
                  style: TextStyle(
                    color: _getStatusColor(),
                    fontWeight: FontWeight.w600,
                    fontSize: 12,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: _getCategoryColor().withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: _getCategoryColor().withOpacity(0.3),
                  ),
                ),
                child: Text(
                  _getCategoryLabel(),
                  style: TextStyle(
                    color: _getCategoryColor(),
                    fontWeight: FontWeight.w600,
                    fontSize: 12,
                  ),
                ),
              ),
            ],
          ),
          
          const SizedBox(height: 16),
          
          // Title
          Text(
            widget.act.title,
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.bold,
              color: AppColors.textPrimary(context),
              height: 1.3,
            ),
          ),
          
          const SizedBox(height: 16),
          
          // Summary
          if (widget.act.summary?.isNotEmpty == true)
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: widget.primaryColor.withOpacity(0.05),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: widget.primaryColor.withOpacity(0.1),
                ),
              ),
              child: Text(
                widget.act.summary!,
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  color: AppColors.textSecondary(context),
                  height: 1.5,
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildTabBar() {
    return Container(
      color: AppColors.cardBackground(context),
      child: TabBar(
        controller: _tabController,
        labelColor: widget.primaryColor,
        unselectedLabelColor: AppColors.textLight(context),
        indicatorColor: widget.primaryColor,
        indicatorWeight: 3,
        tabs: const [
          Tab(text: 'Contenu'),
          Tab(text: 'Détails'),
          Tab(text: 'Références'),
        ],
      ),
    );
  }

  Widget _buildTabContent() {
    return SizedBox(
      height: 600, // Fixed height for the tab content
      child: TabBarView(
        controller: _tabController,
        children: [
          _buildContentTab(),
          _buildDetailsTab(),
          _buildReferencesTab(),
        ],
      ),
    );
  }

  Widget _buildContentTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Contenu intégral',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.bold,
              color: AppColors.textPrimary(context),
            ),
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.cardBackground(context),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: AppColors.borderColor(context),
              ),
            ),
            child: Text(
              widget.act.content,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                height: 1.6,
                color: AppColors.textPrimary(context),
              ),
            ),
          ),
          
          // Tags section
          if (widget.act.tags?.isNotEmpty == true) ...[
            const SizedBox(height: 24),
            Text(
              'Mots-clés',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
                color: AppColors.textPrimary(context),
              ),
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: widget.act.tags!.map((tag) => Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: AppColors.lightBlue.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: AppColors.lightBlue.withOpacity(0.3),
                  ),
                ),
                child: Text(
                  '#$tag',
                  style: TextStyle(
                    color: AppColors.lightBlue,
                    fontWeight: FontWeight.w500,
                    fontSize: 12,
                  ),
                ),
              )).toList(),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildDetailsTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildDetailCard(
            'Informations générales',
            [
              _buildDetailRow('Numéro', widget.act.number),
              _buildDetailRow('Type', _getTypeLabel()),
              _buildDetailRow('Catégorie', _getCategoryLabel()),
              _buildDetailRow('Statut', _getStatusLabel()),
            ],
          ),
          
          const SizedBox(height: 20),
          
          _buildDetailCard(
            'Dates importantes',
            [
              _buildDetailRow(
                'Date de publication',
                AppDateUtils.formatDateTime(widget.act.datePublished),
              ),
              if (widget.act.dateEffective != null)
                _buildDetailRow(
                  'Date d\'entrée en vigueur',
                  AppDateUtils.formatDateTime(widget.act.dateEffective!),
                ),
            ],
          ),
          
          const SizedBox(height: 20),
          
          if (widget.act.officialJournalRef?.isNotEmpty == true)
            _buildDetailCard(
              'Publication officielle',
              [
                _buildDetailRow('Journal Officiel', widget.act.officialJournalRef!),
              ],
            ),
          
          if (widget.act.metadata?.isNotEmpty == true) ...[
            const SizedBox(height: 20),
            _buildDetailCard(
              'Informations supplémentaires',
              widget.act.metadata!.entries.map((entry) =>
                _buildDetailRow(
                  entry.key.replaceAll('_', ' ').toUpperCase(),
                  entry.value.toString(),
                )
              ).toList(),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildReferencesTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (widget.act.relatedActIds?.isNotEmpty == true) ...[
            Text(
              'Actes liés',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
                color: AppColors.textPrimary(context),
              ),
            ),
            const SizedBox(height: 16),
            // TODO: Implement related acts list
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.infoColor(context).withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                'Fonctionnalité en cours de développement',
                style: TextStyle(
                  color: AppColors.infoColor(context),
                ),
              ),
            ),
          ] else ...[
            Center(
              child: Column(
                children: [
                  Icon(
                    Icons.link_off,
                    size: 64,
                    color: AppColors.textLight(context),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Aucune référence',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      color: AppColors.textSecondary(context),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Cet acte n\'a pas de références vers d\'autres documents',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: AppColors.textLight(context),
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildDetailCard(String title, List<Widget> children) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
                color: widget.primaryColor,
              ),
            ),
            const SizedBox(height: 12),
            ...children,
          ],
        ),
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 120,
            child: Text(
              label,
              style: TextStyle(
                fontWeight: FontWeight.w500,
                color: AppColors.textSecondary(context),
                fontSize: 14,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: TextStyle(
                color: AppColors.textPrimary(context),
                fontSize: 14,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFloatingActionButton() {
    return FloatingActionButton.extended(
      onPressed: _downloadPdf,
      backgroundColor: widget.primaryColor,
      foregroundColor: AppColors.pureWhite,
      icon: const Icon(Icons.file_download),
      label: const Text('Télécharger PDF'),
    );
  }

  // Helper methods
  IconData _getTypeIcon() {
    switch (widget.act.type) {
      case 'decree':
        return Icons.description;
      case 'order':
        return Icons.gavel;
      case 'law':
        return Icons.balance;
      case 'communication':
        return Icons.campaign;
      case 'agreement':
        return Icons.public;
      default:
        return Icons.article;
    }
  }

  String _getTypeLabel() {
    switch (widget.act.type) {
      case 'decree':
        return 'Décret présidentiel';
      case 'order':
        return 'Ordonnance';
      case 'law':
        return 'Loi promulguée';
      case 'communication':
        return 'Communiqué officiel';
      case 'agreement':
        return 'Accord international';
      default:
        return 'Acte présidentiel';
    }
  }

  Color _getStatusColor() {
    switch (widget.act.status) {
      case 'active':
        return AppColors.success;
      case 'abrogated':
        return AppColors.accentRed;
      case 'suspended':
        return AppColors.warningColor(context);
      case 'draft':
        return AppColors.infoColor(context);
      default:
        return AppColors.textLight(context);
    }
  }

  String _getStatusLabel() {
    switch (widget.act.status) {
      case 'active':
        return 'En vigueur';
      case 'abrogated':
        return 'Abrogé';
      case 'suspended':
        return 'Suspendu';
      case 'draft':
        return 'Projet';
      default:
        return 'Statut inconnu';
    }
  }

  Color _getCategoryColor() {
    switch (widget.act.category) {
      case 'institutional':
        return AppColors.primaryBlue;
      case 'economic':
        return AppColors.forestGreen;
      case 'social':
        return AppColors.secondaryYellow;
      case 'defense':
        return AppColors.accentRed;
      case 'justice':
        return AppColors.purpleAccent;
      case 'diplomatic':
        return AppColors.lightBlue;
      case 'administrative':
        return AppColors.orangeAccent;
      default:
        return AppColors.textLight(context);
    }
  }

  String _getCategoryLabel() {
    switch (widget.act.category) {
      case 'institutional':
        return 'Institutionnel';
      case 'economic':
        return 'Économique';
      case 'social':
        return 'Social';
      case 'defense':
        return 'Défense';
      case 'justice':
        return 'Justice';
      case 'diplomatic':
        return 'Diplomatique';
      case 'administrative':
        return 'Administratif';
      default:
        return 'Autre';
    }
  }

  void _toggleBookmark() {
    setState(() {
      _isBookmarked = !_isBookmarked;
    });
    
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          _isBookmarked ? 'Ajouté aux favoris' : 'Retiré des favoris',
        ),
        backgroundColor: widget.primaryColor,
        duration: const Duration(seconds: 2),
      ),
    );
  }

  void _shareAct() {
    final text = '${widget.act.title}\n\n${widget.act.summary ?? ""}\n\nSource: Application officielle du Président FAT';
    
    // TODO: Implement actual sharing
    Clipboard.setData(ClipboardData(text: text));
    
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Lien copié dans le presse-papiers'),
        duration: Duration(seconds: 2),
      ),
    );
  }

  void _downloadPdf() {
    // TODO: Implement PDF download
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('Téléchargement en cours...'),
        backgroundColor: widget.primaryColor,
        duration: const Duration(seconds: 2),
      ),
    );
  }
}