import 'package:flutter/material.dart';
import '../../../core/constants/colors.dart';
import '../../../core/constants/app_constants.dart';
import '../../../data/models/presidential_act_model.dart';
import '../../widgets/common/loading_widget.dart';
import '../../widgets/common/error_widget.dart';
import '../../widgets/acts/act_card.dart';
import 'presidential_act_detail_screen.dart';

class PresidentialActsListScreen extends StatefulWidget {
  final String actType;
  final String title;
  final Color primaryColor;
  final IconData icon;

  const PresidentialActsListScreen({
    Key? key,
    required this.actType,
    required this.title,
    required this.primaryColor,
    required this.icon,
  }) : super(key: key);

  @override
  State<PresidentialActsListScreen> createState() => _PresidentialActsListScreenState();
}

class _PresidentialActsListScreenState extends State<PresidentialActsListScreen> {
  final ScrollController _scrollController = ScrollController();
  final TextEditingController _searchController = TextEditingController();
  
  List<PresidentialActModel> _acts = [];
  bool _isLoading = true;
  bool _isLoadingMore = false;
  String? _error;
  int _currentPage = 1;
  bool _hasMoreData = true;
  String? _searchQuery;
  String? _selectedCategory;

  // Mock data for demonstration since API endpoints don't exist yet
  final List<PresidentialActModel> _mockActs = [
    PresidentialActModel(
      id: 1,
      title: 'Décret n°25.001 portant nomination du Premier Ministre',
      content: 'Le Président de la République Centrafricaine décrète...',
      type: 'decree',
      category: 'institutional',
      number: '25.001',
      datePublished: DateTime.parse('2025-01-15T10:00:00Z'),
      dateEffective: DateTime.parse('2025-01-15T10:00:00Z'),
      status: 'active',
      summary: 'Nomination du nouveau Premier Ministre de la République',
      officialJournalRef: 'JO n°001/2025',
      tags: ['nomination', 'premier-ministre', 'gouvernement'],
    ),
    PresidentialActModel(
      id: 2,
      title: 'Ordonnance n°25.002 relative aux mesures économiques',
      content: 'La présente ordonnance vise à...',
      type: 'order',
      category: 'economic',
      number: '25.002',
      datePublished: DateTime.parse('2025-01-20T14:30:00Z'),
      dateEffective: DateTime.parse('2025-02-01T00:00:00Z'),
      status: 'active',
      summary: 'Nouvelles mesures pour stimuler l\'économie nationale',
      officialJournalRef: 'JO n°002/2025',
      tags: ['économie', 'développement', 'mesures'],
    ),
    PresidentialActModel(
      id: 3,
      title: 'Loi n°25.003 sur la protection de l\'environnement',
      content: 'Cette loi établit le cadre juridique...',
      type: 'law',
      category: 'environmental',
      number: '25.003',
      datePublished: DateTime.parse('2025-01-25T09:00:00Z'),
      dateEffective: DateTime.parse('2025-03-01T00:00:00Z'),
      status: 'active',
      summary: 'Nouvelle législation pour la protection environnementale',
      officialJournalRef: 'JO n°003/2025',
      tags: ['environnement', 'protection', 'développement-durable'],
    ),
  ];

  @override
  void initState() {
    super.initState();
    _loadActs();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_scrollController.position.pixels == _scrollController.position.maxScrollExtent) {
      _loadMoreActs();
    }
  }

  Future<void> _loadActs() async {
    setState(() {
      _isLoading = true;
      _error = null;
    });

    try {
      // Simulate API call delay
      await Future.delayed(const Duration(milliseconds: 1500));
      
      // Filter mock data based on act type
      final filteredActs = _mockActs.where((act) {
        if (widget.actType == 'all') return true;
        return act.type == widget.actType;
      }).toList();

      setState(() {
        _acts = filteredActs;
        _isLoading = false;
        _hasMoreData = false; // Mock data is limited
      });
    } catch (e) {
      setState(() {
        _error = e.toString();
        _isLoading = false;
      });
    }
  }

  Future<void> _loadMoreActs() async {
    if (_isLoadingMore || !_hasMoreData) return;

    setState(() {
      _isLoadingMore = true;
    });

    try {
      // Simulate loading more data
      await Future.delayed(const Duration(milliseconds: 1000));
      
      setState(() {
        _isLoadingMore = false;
        _hasMoreData = false; // No more data for mock
      });
    } catch (e) {
      setState(() {
        _isLoadingMore = false;
      });
    }
  }

  Future<void> _refreshActs() async {
    _currentPage = 1;
    _hasMoreData = true;
    await _loadActs();
  }

  void _performSearch(String query) {
    setState(() {
      _searchQuery = query.isEmpty ? null : query;
    });
    _refreshActs();
  }

  void _filterByCategory(String? category) {
    setState(() {
      _selectedCategory = category;
    });
    _refreshActs();
  }

  List<PresidentialActModel> get _filteredActs {
    var filtered = _acts;
    
    if (_searchQuery != null && _searchQuery!.isNotEmpty) {
      filtered = filtered.where((act) =>
        act.title.toLowerCase().contains(_searchQuery!.toLowerCase()) ||
        act.summary?.toLowerCase().contains(_searchQuery!.toLowerCase()) == true ||
        act.number.toLowerCase().contains(_searchQuery!.toLowerCase())
      ).toList();
    }
    
    if (_selectedCategory != null) {
      filtered = filtered.where((act) => act.category == _selectedCategory).toList();
    }
    
    return filtered;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background(context),
      appBar: AppBar(
        title: Text(
          widget.title,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
        backgroundColor: widget.primaryColor,
        foregroundColor: AppColors.pureWhite,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: _showSearchDialog,
          ),
          IconButton(
            icon: const Icon(Icons.filter_list),
            onPressed: _showFilterDialog,
          ),
        ],
      ),
      body: Column(
        children: [
          // Search and filter bar
          if (_searchQuery != null || _selectedCategory != null)
            Container(
              padding: const EdgeInsets.all(16),
              color: widget.primaryColor.withOpacity(0.1),
              child: Row(
                children: [
                  if (_searchQuery != null) ...[
                    Chip(
                      label: Text('Recherche: $_searchQuery'),
                      onDeleted: () => _performSearch(''),
                      backgroundColor: widget.primaryColor.withOpacity(0.2),
                    ),
                    const SizedBox(width: 8),
                  ],
                  if (_selectedCategory != null) ...[
                    Chip(
                      label: Text('Catégorie: $_selectedCategory'),
                      onDeleted: () => _filterByCategory(null),
                      backgroundColor: widget.primaryColor.withOpacity(0.2),
                    ),
                  ],
                ],
              ),
            ),
          
          // Content
          Expanded(
            child: _buildContent(),
          ),
        ],
      ),
    );
  }

  Widget _buildContent() {
    if (_isLoading) {
      return const Center(child: LoadingWidget());
    }

    if (_error != null) {
      return Center(
        child: CustomErrorWidget(
          message: _error!,
          onRetry: _loadActs,
        ),
      );
    }

    final filteredActs = _filteredActs;

    if (filteredActs.isEmpty) {
      return _buildEmptyState();
    }

    return RefreshIndicator(
      onRefresh: _refreshActs,
      color: widget.primaryColor,
      child: ListView.builder(
        controller: _scrollController,
        padding: const EdgeInsets.all(16),
        itemCount: filteredActs.length + (_isLoadingMore ? 1 : 0),
        itemBuilder: (context, index) {
          if (index == filteredActs.length) {
            return const Center(
              child: Padding(
                padding: EdgeInsets.all(16),
                child: LoadingWidget(),
              ),
            );
          }

          final act = filteredActs[index];
          return ActCard(
            act: act,
            primaryColor: widget.primaryColor,
            onTap: () => _navigateToDetail(act),
          );
        },
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            widget.icon,
            size: 64,
            color: AppColors.textLight(context),
          ),
          const SizedBox(height: 16),
          Text(
            'Aucun acte trouvé',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
              color: AppColors.textSecondary(context),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            _searchQuery != null || _selectedCategory != null
                ? 'Essayez de modifier vos filtres de recherche'
                : 'Les actes seront affichés ici une fois disponibles',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: AppColors.textLight(context),
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 24),
          ElevatedButton.icon(
            onPressed: _refreshActs,
            icon: const Icon(Icons.refresh),
            label: const Text('Actualiser'),
            style: ElevatedButton.styleFrom(
              backgroundColor: widget.primaryColor,
              foregroundColor: AppColors.pureWhite,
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
        content: TextField(
          controller: _searchController,
          decoration: const InputDecoration(
            hintText: 'Entrez votre recherche...',
            border: OutlineInputBorder(),
            prefixIcon: Icon(Icons.search),
          ),
          autofocus: true,
          onSubmitted: (value) {
            Navigator.pop(context);
            _performSearch(value);
          },
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Annuler'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              _performSearch(_searchController.text);
            },
            child: const Text('Rechercher'),
          ),
        ],
      ),
    );
  }

  void _showFilterDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Filtrer par catégorie'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _buildCategoryOption(null, 'Toutes les catégories'),
            _buildCategoryOption('institutional', 'Institutionnel'),
            _buildCategoryOption('economic', 'Économique'),
            _buildCategoryOption('social', 'Social'),
            _buildCategoryOption('defense', 'Défense'),
            _buildCategoryOption('justice', 'Justice'),
            _buildCategoryOption('diplomatic', 'Diplomatique'),
            _buildCategoryOption('administrative', 'Administratif'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Fermer'),
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryOption(String? category, String label) {
    return ListTile(
      title: Text(label),
      leading: Radio<String?>(
        value: category,
        groupValue: _selectedCategory,
        onChanged: (value) {
          Navigator.pop(context);
          _filterByCategory(value);
        },
        activeColor: widget.primaryColor,
      ),
      onTap: () {
        Navigator.pop(context);
        _filterByCategory(category);
      },
    );
  }

  void _navigateToDetail(PresidentialActModel act) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => PresidentialActDetailScreen(
          act: act,
          primaryColor: widget.primaryColor,
        ),
      ),
    );
  }
}