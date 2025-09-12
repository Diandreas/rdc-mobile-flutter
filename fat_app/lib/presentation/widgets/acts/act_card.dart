import 'package:flutter/material.dart';
import '../../../core/constants/colors.dart';
import '../../../data/models/presidential_act_model.dart';
import '../../../core/utils/date_utils.dart';

class ActCard extends StatelessWidget {
  final PresidentialActModel act;
  final Color primaryColor;
  final VoidCallback onTap;

  const ActCard({
    Key? key,
    required this.act,
    required this.primaryColor,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                AppColors.cardBackground(context),
                AppColors.cardBackground(context).withValues(alpha: 0.95),
              ],
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header with type and status
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: primaryColor.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: primaryColor.withOpacity(0.3),
                        width: 1,
                      ),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          _getTypeIcon(),
                          size: 14,
                          color: primaryColor,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          _getTypeLabel(),
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: primaryColor,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Spacer(),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                    decoration: BoxDecoration(
                      color: _getStatusColor().withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      _getStatusLabel(),
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w500,
                        color: _getStatusColor(),
                      ),
                    ),
                  ),
                ],
              ),
              
              const SizedBox(height: 12),
              
              // Act number and reference
              if (act.actNumber.isNotEmpty)
                Row(
                  children: [
                    Icon(
                      Icons.tag,
                      size: 14,
                      color: AppColors.textLight(context),
                    ),
                    const SizedBox(width: 4),
                    Text(
                      act.actNumber,
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        color: AppColors.textLight(context),
                      ),
                    ),
                  ],
                ),
              
              const SizedBox(height: 8),
              
              // Title
              Text(
                act.title,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: AppColors.textPrimary(context),
                  height: 1.3,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              
              const SizedBox(height: 8),
              
              // Summary / Description
              if (act.description?.isNotEmpty == true)
                Text(
                  act.description!,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: AppColors.textSecondary(context),
                    height: 1.4,
                  ),
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                ),
              
              const SizedBox(height: 12),
              
              // Tags (non disponibles dans le modèle actuel) – section masquée
              
              const SizedBox(height: 12),
              
              // Footer with dates and category
              Row(
                children: [
                  Icon(
                    Icons.calendar_today,
                    size: 14,
                    color: AppColors.textLight(context),
                  ),
                  const SizedBox(width: 4),
                  Text(
                    'Signé le ${AppDateUtils.formatDate(act.signatureDate)}',
                    style: TextStyle(
                      fontSize: 12,
                      color: AppColors.textLight(context),
                    ),
                  ),
                  const Spacer(),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                    decoration: BoxDecoration(
                      color: _getCategoryColor().withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Text(
                      _getCategoryLabel(),
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w500,
                        color: _getCategoryColor(),
                      ),
                    ),
                  ),
                ],
              ),
              
              // Dates supplémentaires – non disponibles dans le modèle actuel
            ],
          ),
        ),
      ),
    );
  }

  IconData _getTypeIcon() {
    switch (act.actType) {
      case 'decree':
        return Icons.description;
      case 'order':
        return Icons.gavel;
      case 'nomination':
        return Icons.badge;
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
    switch (act.actType) {
      case 'decree':
        return 'Décret';
      case 'order':
        return 'Ordonnance';
      case 'nomination':
        return 'Nomination';
      case 'law':
        return 'Loi';
      case 'communication':
        return 'Communiqué';
      case 'agreement':
        return 'Accord';
      default:
        return 'Acte';
    }
  }

  Color _getStatusColor() {
    // Le modèle ne fournit pas un champ de statut explicite; on déduit à partir de isActive
    return act.isActive ? AppColors.success : AppColors.accentRed;
  }

  String _getStatusLabel() {
    return act.isActive ? 'En vigueur' : 'Inactif';
  }

  Color _getCategoryColor() {
    // Utilise le type d'acte comme catégorie d'affichage
    switch (act.actType) {
      case 'institutional':
        return AppColors.primaryBlue;
      case 'economic':
        return AppColors.forestGreen;
      case 'social':
        return AppColors.secondaryYellow;
      case 'defense':
        return AppColors.accentRed;
      case 'justice':
        return AppColors.darkBlue;
      case 'diplomatic':
        return AppColors.lightBlue;
      case 'administrative':
        return AppColors.orangeAccent;
      case 'decree':
        return AppColors.primaryBlue;
      case 'order':
        return AppColors.orangeAccent;
      case 'nomination':
        return AppColors.lightBlue;
      case 'law':
        return AppColors.forestGreen;
      case 'communication':
        return AppColors.secondaryYellow;
      case 'agreement':
        return AppColors.darkBlue;
      default:
        return AppColors.textLightLight;
    }
  }

  String _getCategoryLabel() {
    // Utilise le type ou une catégorie dérivée pour l'étiquette
    switch (act.actType) {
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
      case 'decree':
        return 'Décret';
      case 'order':
        return 'Ordonnance';
      case 'nomination':
        return 'Nomination';
      case 'law':
        return 'Loi';
      case 'communication':
        return 'Communiqué';
      case 'agreement':
        return 'Accord';
      default:
        return 'Autre';
    }
  }
}