import 'package:flutter/material.dart';

class BiographyScreen extends StatelessWidget {
  const BiographyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: _buildAppBar(context),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Photo du président
            _buildPresidentPhoto(),
            
            // Texte biographique
            _buildBiographyText(),
            
            // Tableaux d'informations
            _buildInfoTables(),
            
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  PreferredSizeWidget _buildAppBar(BuildContext context) {
    return AppBar(
      backgroundColor: const Color(0xFF003F7F), // Bleu foncé
      elevation: 0,
      leading: IconButton(
        icon: const Icon(Icons.arrow_back, color: Colors.white),
        onPressed: () => Navigator.pop(context),
      ),
      title: const Text(
        'Biographie',
        style: TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
        ),
      ),
      centerTitle: true,
    );
  }

  Widget _buildPresidentPhoto() {
    return SizedBox(
      width: double.infinity,
      height: 300,
      child: Image.asset(
        'assets/images/president.jpeg',
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) {
          return Image.network(
            'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=400&h=300&fit=crop&crop=face',
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) {
              return Container(
                color: const Color(0xFF003F7F),
                child: const Center(
                  child: Icon(
                      Icons.person,
                    size: 100,
                    color: Colors.white,
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }

  Widget _buildBiographyText() {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: const Text(
        'Faustin-Archange TOUADERA, né à Bangui le 21 avril 1957, est un professeur et homme d\'État centrafricain, Premier ministre de 2008 à 2013, puis président de la République à partir de mars 2016.',
        style: TextStyle(
          fontSize: 16,
          height: 1.5,
          color: Colors.black87,
        ),
      ),
    );
  }

  Widget _buildInfoTables() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        children: [
          _buildInfoTable(
            title: 'Président de la République Centrafricaine',
            subtitle: 'En fonction depuis le 30 mars 2016',
            items: [
              {'Élection': '15 février 2016'},
              {'Réélection': '27 décembre 2020'},
            ],
          ),
          
          const SizedBox(height: 20),
          
          _buildInfoTable(
            title: 'Premier ministre de Centrafrique',
            subtitle: '22 janvier 2008 – 3 février 2013 (5 ans et 12 jours)',
            items: [],
          ),
          
          const SizedBox(height: 20),
          
          _buildInfoTable(
            title: 'Biographie',
            subtitle: '',
            items: [
              {'Nom de naissance ': '   Faustin-Archange TOUADERA'},
              {'Date de naissance ': '  21 avril 1957'},
              {'Lieu de naissance ': '  Bangui (Oubangui-Chari)'},
              {'Nationalité': '  Centrafricaine'},
              {'Parti politique': 'KNK (jusqu\'en 2015), Indépendant (2015-2019), MCU (depuis 2019)'},
              {'Diplômé de': 'Université de Bangui, Université Félix-Houphouët-Boigny, Université Lille-I, Université de Yaoundé'},
              {'Profession': 'Enseignant'},
              {'Religion': 'Baptisme'},
              {'Résidence': 'Palais de la Renaissance (Bangui)'},
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildInfoTable({
    required String title,
    required String subtitle,
    required List<Map<String, String>> items,
  }) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withValues(alpha: 0.1),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          // En-tête du tableau
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: const BoxDecoration(
              color: Color(0xFFE3F2FD), // Bleu clair
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(8),
                topRight: Radius.circular(8),
              ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
                  style: const TextStyle(
                    fontSize: 16,
              fontWeight: FontWeight.bold,
                    color: Color(0xFF003F7F),
                  ),
                ),
                if (subtitle.isNotEmpty) ...[
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: const TextStyle(
                      fontSize: 14,
                      color: Color(0xFF003F7F),
                    ),
                  ),
                ],
              ],
            ),
          ),
          
          // Corps du tableau
          Container(
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(8),
                bottomRight: Radius.circular(8),
              ),
            ),
            child: Column(
              children: items.map((item) {
                final entry = item.entries.first;
                return Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  decoration: BoxDecoration(
                    border: Border(
                      bottom: BorderSide(
                        color: Colors.grey.shade200,
                        width: 1,
                      ),
                    ),
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(
                        width: 120,
                        child: Text(
                          entry.key,
                          style: const TextStyle(
                            fontWeight: FontWeight.w500,
                            color: Colors.black87,
                          ),
                        ),
                      ),
                      Expanded(
                        child: Text(
                          entry.value,
                          style: const TextStyle(
                            color: Colors.black87,
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }
}
