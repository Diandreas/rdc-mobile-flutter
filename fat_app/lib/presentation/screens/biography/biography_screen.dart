import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../../core/constants/colors.dart';
import '../../../core/constants/app_constants.dart';
import '../../widgets/common/custom_app_bar.dart';

class BiographyScreen extends StatelessWidget {
  const BiographyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(title: 'Biographie'),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Header avec photo
            _buildHeader(),
            
            // Contenu biographique
            _buildBiographyContent(context),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      height: 300,
      decoration: const BoxDecoration(
        gradient: AppColors.headerGradient,
      ),
      child: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Photo du président
            Container(
              width: 150,
              height: 150,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: AppColors.pureWhite,
                  width: 4,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.3),
                    blurRadius: 20,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              child: ClipOval(
                child: CachedNetworkImage(
                  imageUrl: 'https://via.placeholder.com/300x300/003f7f/ffffff?text=FAT',
                  fit: BoxFit.cover,
                  placeholder: (context, url) => Container(
                    color: AppColors.pureWhite,
                    child: const Icon(
                      Icons.person,
                      size: 80,
                      color: AppColors.primaryBlue,
                    ),
                  ),
                  errorWidget: (context, url, error) => Container(
                    color: AppColors.pureWhite,
                    child: const Icon(
                      Icons.person,
                      size: 80,
                      color: AppColors.primaryBlue,
                    ),
                  ),
                ),
              ),
            ),
            
            const SizedBox(height: 20),
            
            // Nom et titre
            Text(
              AppConstants.presidentName,
              style: const TextStyle(
                color: AppColors.pureWhite,
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
            
            const SizedBox(height: 8),
            
            Text(
              AppConstants.presidentTitle,
              style: const TextStyle(
                color: AppColors.pureWhite,
                fontSize: 16,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBiographyContent(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Section Présentation
          _buildSection(
            context,
            title: 'Présentation',
            content: 'Faustin Archange Touadéra est le Président de la République Centrafricaine depuis 2016. '
                    'Mathématicien de formation, il a consacré sa vie au service de son pays et de son peuple.',
          ),
          
          const SizedBox(height: 24),
          
          // Section Formation
          _buildSection(
            context,
            title: 'Formation',
            content: 'Docteur en mathématiques, le Président Touadéra a fait ses études supérieures '
                    'en mathématiques et a enseigné à l\'Université de Bangui avant d\'entrer en politique.',
          ),
          
          const SizedBox(height: 24),
          
          // Section Carrière politique
          _buildSection(
            context,
            title: 'Carrière politique',
            content: 'Ancien Premier ministre de 2008 à 2013, il a été élu Président de la République '
                    'en 2016 et réélu en 2020. Il œuvre pour la paix, la réconciliation et le développement '
                    'de la République Centrafricaine.',
          ),
          
          const SizedBox(height: 24),
          
          // Section Réalisations
          _buildSection(
            context,
            title: 'Principales réalisations',
            content: '• Rétablissement de la paix et de la sécurité\n'
                    '• Réconciliation nationale\n'
                    '• Développement des infrastructures\n'
                    '• Amélioration de l\'éducation\n'
                    '• Modernisation de l\'administration',
          ),
          
          const SizedBox(height: 40),
        ],
      ),
    );
  }

  Widget _buildSection(BuildContext context, {
    required String title,
    required String content,
  }) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
              color: AppColors.primaryBlue,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            content,
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
              height: 1.6,
              color: AppColors.textPrimary,
            ),
          ),
        ],
      ),
    );
  }


}
