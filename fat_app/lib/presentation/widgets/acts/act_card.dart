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
                AppColors.cardBackground(context).withOpacity(0.95),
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
                      color: _getStatusColor().withOpacity(0.1),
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
              if (act.number.isNotEmpty)
                Row(
                  children: [
                    Icon(
                      Icons.tag,
                      size: 14,
                      color: AppColors.textLight(context),
                    ),
                    const SizedBox(width: 4),
                    Text(
                      act.number,
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        color: AppColors.textLight(context),
                      ),
                    ),
                    if (act.officialJournalRef?.isNotEmpty == true) ...[
                      const SizedBox(width: 8),
                      Text(
                        '• ${act.officialJournalRef}',
                        style: TextStyle(
                          fontSize: 12,
                          color: AppColors.textLight(context),
                        ),
                      ),
                    ],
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
              
              // Summary
              if (act.summary?.isNotEmpty == true)
                Text(
                  act.summary!,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: AppColors.textSecondary(context),
                    height: 1.4,
                  ),
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                ),
              
              const SizedBox(height: 12),
              
              // Tags
              if (act.tags?.isNotEmpty == true)
                Wrap(
                  spacing: 6,
                  runSpacing: 4,
                  children: act.tags!.take(3).map((tag) => Container(
                    padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                    decoration: BoxDecoration(
                      color: AppColors.lightBlue.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Text(
                      '#$tag',
                      style: TextStyle(
                        fontSize: 10,
                        color: AppColors.lightBlue,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  )).toList(),
                ),
              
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
                    'Publié le ${AppDateUtils.formatDate(act.datePublished)}',
                    style: TextStyle(
                      fontSize: 12,
                      color: AppColors.textLight(context),
                    ),
                  ),
                  const Spacer(),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                    decoration: BoxDecoration(
                      color: _getCategoryColor().withOpacity(0.1),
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
              
              // Effective date if different from published date
              if (act.dateEffective != null && 
                  act.dateEffective!.isAfter(act.datePublished))
                Padding(
                  padding: const EdgeInsets.only(top: 4),
                  child: Row(
                    children: [
                      Icon(
                        Icons.schedule,
                        size: 14,
                        color: AppColors.warningColor(context),
                      ),
                      const SizedBox(width: 4),
                      Text(
                        'Effectif le ${AppDateUtils.formatDate(act.dateEffective!)}',
                        style: TextStyle(
                          fontSize: 12,
                          color: AppColors.warningColor(context),
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  IconData _getTypeIcon() {
    switch (act.type) {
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
    switch (act.type) {
      case 'decree':
        return 'Décret';
      case 'order':
        return 'Ordonnance';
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
    switch (act.status) {
      case 'active':
        return AppColors.success;
      case 'abrogated':
        return AppColors.accentRed;
      case 'suspended':
        return AppColors.warningColor(null);
      case 'draft':
        return AppColors.infoColor(null);
      default:
        return AppColors.textLight(null);
    }
  }

  String _getStatusLabel() {
    switch (act.status) {
      case 'active':
        return 'En vigueur';
      case 'abrogated':
        return 'Abrogé';
      case 'suspended':
        return 'Suspendu';
      case 'draft':
        return 'Projet';
      default:
        return 'Inconnu';
    }
  }

  Color _getCategoryColor() {
    switch (act.category) {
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
        return AppColors.textLight(null);
    }
  }

  String _getCategoryLabel() {
    switch (act.category) {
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
}