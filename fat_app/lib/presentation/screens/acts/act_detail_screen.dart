import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:fat_app/presentation/widgets/common/custom_app_bar.dart';
import 'package:fat_app/data/models/social_link_model.dart';
import 'package:fat_app/core/constants/colors.dart';
import 'package:fat_app/core/utils/date_utils.dart';

class ActDetailScreen extends StatefulWidget {
  const ActDetailScreen({Key? key}) : super(key: key);

  @override
  State<ActDetailScreen> createState() => _ActDetailScreenState();
}

class _ActDetailScreenState extends State<ActDetailScreen> {
  late SocialLinkModel act;
  bool _isExpanded = false;

  @override
  void initState() {
    super.initState();
    act = Get.arguments as SocialLinkModel;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: act.actTypeDisplayName,
        showBackButton: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.share),
            onPressed: _shareAct,
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeader(),
            _buildContent(),
            if (act.documentUrl != null) _buildDocumentSection(),
            const SizedBox(height: 20),
          ],
        ),
      ),
      floatingActionButton: act.documentUrl != null
          ? FloatingActionButton.extended(
              onPressed: _openDocument,
              backgroundColor: _getActTypeColor(),
              icon: const Icon(Icons.download),
              label: const Text('Télécharger'),
            )
          : null,
    );
  }

  Widget _buildHeader() {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            _getActTypeColor().withOpacity(0.1),
            Colors.white,
          ],
        ),
      ),
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: _getActTypeColor().withOpacity(0.2),
                  borderRadius: BorderRadius.circular(25),
                  border: Border.all(
                    color: _getActTypeColor().withOpacity(0.5),
                  ),
                ),
                child: Text(
                  act.displayNumber,
                  style: TextStyle(
                    color: _getActTypeColor(),
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
              ),
              const Spacer(),
              if (act.isFeatured)
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.accentRed.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: const [
                      Icon(
                        Icons.star,
                        size: 14,
                        color: AppColors.accentRed,
                      ),
                      SizedBox(width: 4),
                      Text(
                        'Important',
                        style: TextStyle(
                          fontSize: 12,
                          color: AppColors.accentRed,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            act.title,
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: AppColors.textPrimary(context),
              height: 1.3,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            act.description,
            style: TextStyle(
              fontSize: 16,
              color: AppColors.textSecondary(context),
              height: 1.4,
            ),
          ),
          const SizedBox(height: 16),
          _buildMetadata(),
        ],
      ),
    );
  }

  Widget _buildMetadata() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: Colors.grey[200]!,
        ),
      ),
      child: Column(
        children: [
          _buildMetadataRow(
            Icons.location_on_outlined,
            'Lieu de signature',
            act.signatureLocation,
          ),
          const SizedBox(height: 12),
          _buildMetadataRow(
            Icons.access_time,
            'Date de signature',
            AppDateUtils.formatDate(DateTime.parse(act.signatureDate)),
          ),
          const SizedBox(height: 12),
          _buildMetadataRow(
            Icons.category_outlined,
            'Type d\'acte',
            act.actTypeDisplayName,
          ),
        ],
      ),
    );
  }

  Widget _buildMetadataRow(IconData icon, String label, String value) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(
          icon,
          size: 18,
          color: _getActTypeColor(),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey[600],
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                value,
                style: TextStyle(
                  fontSize: 14,
                  color: AppColors.textPrimary(context),
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildContent() {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                'Contenu de l\'acte',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: _getActTypeColor(),
                ),
              ),
              const Spacer(),
              TextButton.icon(
                onPressed: () {
                  Clipboard.setData(ClipboardData(text: act.content));
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Contenu copié dans le presse-papier'),
                      duration: Duration(seconds: 2),
                    ),
                  );
                },
                icon: const Icon(Icons.copy, size: 16),
                label: const Text('Copier'),
                style: TextButton.styleFrom(
                  foregroundColor: _getActTypeColor(),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.grey[50],
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: Colors.grey[200]!,
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AnimatedCrossFade(
                  firstChild: Text(
                    act.content.length > 500
                        ? '${act.content.substring(0, 500)}...'
                        : act.content,
                    style: TextStyle(
                      fontSize: 15,
                      height: 1.6,
                      color: AppColors.textPrimary(context),
                    ),
                  ),
                  secondChild: Text(
                    act.content,
                    style: TextStyle(
                      fontSize: 15,
                      height: 1.6,
                      color: AppColors.textPrimary(context),
                    ),
                  ),
                  crossFadeState: _isExpanded
                      ? CrossFadeState.showSecond
                      : CrossFadeState.showFirst,
                  duration: const Duration(milliseconds: 300),
                ),
                if (act.content.length > 500)
                  Padding(
                    padding: const EdgeInsets.only(top: 12),
                    child: TextButton(
                      onPressed: () {
                        setState(() {
                          _isExpanded = !_isExpanded;
                        });
                      },
                      style: TextButton.styleFrom(
                        foregroundColor: _getActTypeColor(),
                        padding: EdgeInsets.zero,
                      ),
                      child: Text(
                        _isExpanded ? 'Voir moins' : 'Lire la suite',
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDocumentSection() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              _getActTypeColor().withOpacity(0.05),
              _getActTypeColor().withOpacity(0.1),
            ],
          ),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: _getActTypeColor().withOpacity(0.2),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  Icons.description,
                  color: _getActTypeColor(),
                  size: 24,
                ),
                const SizedBox(width: 12),
                Text(
                  'Document officiel',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: _getActTypeColor(),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              'Le document PDF officiel de cet acte est disponible au téléchargement.',
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey[700],
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: _openDocument,
                icon: const Icon(Icons.download),
                label: const Text('Télécharger le document'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: _getActTypeColor(),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Color _getActTypeColor() {
    switch (act.actType) {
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
      default:
        return AppColors.orangeAccent;
    }
  }

  void _shareAct() {
    final text = '''
${act.title}

${act.description}

Signé à ${act.signatureLocation} le ${AppDateUtils.formatDate(DateTime.parse(act.signatureDate))}

${act.content.length > 200 ? '${act.content.substring(0, 200)}...' : act.content}
''';

    Share.share(text, subject: act.title);
  }

  Future<void> _openDocument() async {
    if (act.documentUrl != null) {
      try {
        final uri = Uri.parse(act.documentUrl!);
        if (await canLaunchUrl(uri)) {
          await launchUrl(uri, mode: LaunchMode.externalApplication);
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Impossible d\'ouvrir le document'),
              backgroundColor: Colors.red,
            ),
          );
        }
      } catch (e) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Erreur: ${e.toString()}'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }
}