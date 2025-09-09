import 'package:flutter/material.dart';
import 'package:share_plus/share_plus.dart';
import '../../../data/models/quote_model.dart';
import '../../../core/constants/colors.dart';
import '../../../core/utils/date_utils.dart';

class QuoteCard extends StatelessWidget {
  final QuoteModel quote;
  final bool isCompact;
  final VoidCallback? onTap;
  
  const QuoteCard({
    super.key,
    required this.quote,
    this.isCompact = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.zero,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                AppColors.primaryBlue.withValues(alpha: 0.1),
                AppColors.secondaryYellow.withValues(alpha: 0.05),
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: AppColors.primaryBlue.withValues(alpha: 0.2),
              width: 1,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Quote icon
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: AppColors.primaryBlue,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Icon(
                      Icons.format_quote,
                      color: AppColors.pureWhite,
                      size: 20,
                    ),
                  ),
                  const Spacer(),
                  if (!isCompact)
                    IconButton(
                      icon: const Icon(Icons.share, size: 20),
                      onPressed: () => _shareQuote(),
                      color: AppColors.primaryBlue,
                    ),
                ],
              ),
              const SizedBox(height: 16),
              
              // Quote content
              Text(
                '"${quote.quote ?? "Citation non disponible"}"',
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  fontStyle: FontStyle.italic,
                  height: 1.5,
                  color: AppColors.textPrimary(context),
                ),
                maxLines: isCompact ? 3 : null,
                overflow: isCompact ? TextOverflow.ellipsis : null,
              ),
              
              const SizedBox(height: 16),
              
              // Attribution
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '— ${quote.author ?? "Auteur inconnu"}',
                          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            fontWeight: FontWeight.w600,
                            color: AppColors.primaryBlue,
                          ),
                        ),
                        if (quote.source != null || quote.date != null) ...[
                          const SizedBox(height: 4),
                          Text(
                            _buildAttributionText(),
                            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: AppColors.textSecondary(context),
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                ],
              ),
              
              if (!isCompact && quote.context != null) ...[
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: AppColors.background(context),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    quote.context!,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: AppColors.textSecondary(context),
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  String _buildAttributionText() {
    final List<String> parts = [];
    
    if (quote.source != null) {
      parts.add(quote.source!);
    }
    
    if (quote.date != null) {
      final date = AppDateUtils.parseDate(quote.date);
      if (date != null) {
        parts.add(AppDateUtils.formatDate(date));
      }
    }
    
    return parts.join(' • ');
  }

  void _shareQuote() {
    Share.share('"${quote.quote ?? "Citation non disponible"}" — ${quote.author ?? "Auteur inconnu"}');
  }
}
