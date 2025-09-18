import 'package:flutter/material.dart';
import '../../../core/constants/colors.dart';

class FilterCriteria {
  String? category;
  DateTime? dateFrom;
  DateTime? dateTo;
  String? sortOrder;
  bool? featured;
  String? type;

  FilterCriteria({
    this.category,
    this.dateFrom,
    this.dateTo,
    this.sortOrder,
    this.featured,
    this.type,
  });

  FilterCriteria copyWith({
    String? category,
    DateTime? dateFrom,
    DateTime? dateTo,
    String? sortOrder,
    bool? featured,
    String? type,
  }) {
    return FilterCriteria(
      category: category ?? this.category,
      dateFrom: dateFrom ?? this.dateFrom,
      dateTo: dateTo ?? this.dateTo,
      sortOrder: sortOrder ?? this.sortOrder,
      featured: featured ?? this.featured,
      type: type ?? this.type,
    );
  }

  bool get hasActiveFilters {
    return category != null ||
           dateFrom != null ||
           dateTo != null ||
           sortOrder != null ||
           featured != null ||
           type != null;
  }

  void clear() {
    category = null;
    dateFrom = null;
    dateTo = null;
    sortOrder = null;
    featured = null;
    type = null;
  }
}

class AdvancedFilterDialog extends StatefulWidget {
  final FilterCriteria initialCriteria;
  final String contentType; // 'news', 'videos', 'photos', 'speeches', 'acts'
  final Function(FilterCriteria) onApplyFilters;

  const AdvancedFilterDialog({
    super.key,
    required this.initialCriteria,
    required this.contentType,
    required this.onApplyFilters,
  });

  @override
  State<AdvancedFilterDialog> createState() => _AdvancedFilterDialogState();
}

class _AdvancedFilterDialogState extends State<AdvancedFilterDialog> {
  late FilterCriteria _criteria;

  @override
  void initState() {
    super.initState();
    _criteria = FilterCriteria(
      category: widget.initialCriteria.category,
      dateFrom: widget.initialCriteria.dateFrom,
      dateTo: widget.initialCriteria.dateTo,
      sortOrder: widget.initialCriteria.sortOrder,
      featured: widget.initialCriteria.featured,
      type: widget.initialCriteria.type,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      child: Container(
        constraints: const BoxConstraints(maxWidth: 400, maxHeight: 600),
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeader(),
            const SizedBox(height: 24),
            Flexible(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildCategoryFilter(),
                    const SizedBox(height: 20),
                    _buildDateFilter(),
                    const SizedBox(height: 20),
                    _buildSortFilter(),
                    const SizedBox(height: 20),
                    _buildFeaturedFilter(),
                    if (widget.contentType == 'acts') ...[
                      const SizedBox(height: 20),
                      _buildActTypeFilter(),
                    ],
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),
            _buildActionButtons(),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Row(
      children: [
        Icon(
          Icons.filter_list,
          color: AppColors.primaryBlue,
          size: 24,
        ),
        const SizedBox(width: 12),
        Text(
          'Filtres avancés',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.bold,
            color: AppColors.primaryBlue,
          ),
        ),
        const Spacer(),
        IconButton(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(Icons.close),
        ),
      ],
    );
  }

  Widget _buildCategoryFilter() {
    final categories = _getCategoriesForContentType();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Catégorie',
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 8),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 12),
          decoration: BoxDecoration(
            border: Border.all(color: AppColors.border(context)),
            borderRadius: BorderRadius.circular(8),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String?>(
              value: _criteria.category,
              hint: const Text('Toutes les catégories'),
              items: [
                const DropdownMenuItem<String?>(
                  value: null,
                  child: Text('Toutes les catégories'),
                ),
                ...categories.map((category) => DropdownMenuItem<String>(
                  value: category,
                  child: Text(category),
                )),
              ],
              onChanged: (value) {
                setState(() {
                  _criteria.category = value;
                });
              },
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildDateFilter() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Période',
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            Expanded(
              child: _buildDateField(
                label: 'Du',
                date: _criteria.dateFrom,
                onDateSelected: (date) {
                  setState(() {
                    _criteria.dateFrom = date;
                  });
                },
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _buildDateField(
                label: 'Au',
                date: _criteria.dateTo,
                onDateSelected: (date) {
                  setState(() {
                    _criteria.dateTo = date;
                  });
                },
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildDateField({
    required String label,
    required DateTime? date,
    required Function(DateTime) onDateSelected,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: Theme.of(context).textTheme.bodySmall,
        ),
        const SizedBox(height: 4),
        InkWell(
          onTap: () async {
            final selectedDate = await showDatePicker(
              context: context,
              initialDate: date ?? DateTime.now(),
              firstDate: DateTime(2020),
              lastDate: DateTime.now(),
            );
            if (selectedDate != null) {
              onDateSelected(selectedDate);
            }
          },
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              border: Border.all(color: AppColors.border(context)),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              date != null
                  ? '${date!.day}/${date!.month}/${date!.year}'
                  : 'Sélectionner',
              style: TextStyle(
                color: date != null
                    ? AppColors.textPrimary(context)
                    : AppColors.textSecondary(context),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSortFilter() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Trier par',
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 8),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 12),
          decoration: BoxDecoration(
            border: Border.all(color: AppColors.border(context)),
            borderRadius: BorderRadius.circular(8),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String?>(
              value: _criteria.sortOrder,
              hint: const Text('Date (plus récent)'),
              items: const [
                DropdownMenuItem<String?>(
                  value: null,
                  child: Text('Date (plus récent)'),
                ),
                DropdownMenuItem<String>(
                  value: 'date_asc',
                  child: Text('Date (plus ancien)'),
                ),
                DropdownMenuItem<String>(
                  value: 'title_asc',
                  child: Text('Titre (A-Z)'),
                ),
                DropdownMenuItem<String>(
                  value: 'title_desc',
                  child: Text('Titre (Z-A)'),
                ),
              ],
              onChanged: (value) {
                setState(() {
                  _criteria.sortOrder = value;
                });
              },
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildFeaturedFilter() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Statut',
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            Expanded(
              child: CheckboxListTile(
                title: const Text('En vedette uniquement'),
                value: _criteria.featured ?? false,
                onChanged: (value) {
                  setState(() {
                    _criteria.featured = value;
                  });
                },
                controlAffinity: ListTileControlAffinity.leading,
                contentPadding: EdgeInsets.zero,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildActTypeFilter() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Type d\'acte',
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 8),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 12),
          decoration: BoxDecoration(
            border: Border.all(color: AppColors.border(context)),
            borderRadius: BorderRadius.circular(8),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String?>(
              value: _criteria.type,
              hint: const Text('Tous les types'),
              items: const [
                DropdownMenuItem<String?>(
                  value: null,
                  child: Text('Tous les types'),
                ),
                DropdownMenuItem<String>(
                  value: '1',
                  child: Text('Décrets'),
                ),
                DropdownMenuItem<String>(
                  value: '2',
                  child: Text('Arrêtés'),
                ),
                DropdownMenuItem<String>(
                  value: '3',
                  child: Text('Ordonnances'),
                ),
                DropdownMenuItem<String>(
                  value: '4',
                  child: Text('Décisions'),
                ),
              ],
              onChanged: (value) {
                setState(() {
                  _criteria.type = value;
                });
              },
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildActionButtons() {
    return Row(
      children: [
        if (_criteria.hasActiveFilters)
          TextButton(
            onPressed: () {
              setState(() {
                _criteria.clear();
              });
            },
            child: const Text('Effacer tout'),
          ),
        const Spacer(),
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Annuler'),
        ),
        const SizedBox(width: 12),
        ElevatedButton(
          onPressed: () {
            widget.onApplyFilters(_criteria);
            Navigator.pop(context);
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.primaryBlue,
            foregroundColor: AppColors.pureWhite,
          ),
          child: const Text('Appliquer'),
        ),
      ],
    );
  }

  List<String> _getCategoriesForContentType() {
    switch (widget.contentType) {
      case 'news':
        return ['Politique', 'Économie', 'Social', 'International', 'Culture'];
      case 'videos':
        return ['Discours', 'Conférence', 'Céremonie', 'Visite officielle'];
      case 'photos':
        return ['Portrait officiel', 'Cérémonie', 'Visite', 'Événement'];
      case 'speeches':
        return ['Discours nation', 'Allocution', 'Conférence', 'Interview'];
      default:
        return [];
    }
  }
}