import 'package:flutter/material.dart';
import 'package:dio/dio.dart';
import 'package:get/get.dart';
import '../../widgets/common/loading_widget.dart';
import '../../widgets/common/error_widget.dart' as CommonErrorWidget;
import '../../../data/models/social_link_model.dart';
import '../../../data/services/social_links_service.dart';
import '../../../core/constants/colors.dart';
import '../../../core/constants/api_config.dart';
import 'act_detail_screen.dart';
import '../../../core/utils/date_utils.dart';

class ActsByTypeScreen extends StatefulWidget {
  final String actType;
  final String title;
  final Color color;

  const ActsByTypeScreen({
    Key? key,
    required this.actType,
    required this.title,
    required this.color,
  }) : super(key: key);

  @override
  State<ActsByTypeScreen> createState() => _ActsByTypeScreenState();
}

class _ActsByTypeScreenState extends State<ActsByTypeScreen> {
  late SocialLinksService _socialLinksService;
  List<SocialLinkModel> _acts = [];
  bool _isLoading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    final dio = Dio();
    dio.options.baseUrl = ApiConfig.getCurrentBaseUrl();
    dio.options.connectTimeout = ApiConfig.connectionTimeout;
    dio.options.receiveTimeout = ApiConfig.receiveTimeout;
    dio.options.headers.addAll(ApiConfig.defaultHeaders);
    _socialLinksService = SocialLinksService(dio);
    _loadActsByType();
  }

  Future<void> _loadActsByType() async {
    setState(() {
      _isLoading = true;
      _error = null;
    });

    final result = await _socialLinksService.getActsByType(widget.actType);
    result.fold(
      (error) {
        setState(() {
          _error = error;
          _isLoading = false;
        });
      },
      (acts) {
        setState(() {
          _acts = acts;
          _isLoading = false;
        });
      },
    );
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
            fontSize: 20,
          ),
        ),
        backgroundColor: widget.color,
        foregroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
      ),
      body: _isLoading
          ? const LoadingWidget()
          : _error != null
              ? _buildErrorWidget()
              : _buildActsList(),
    );
  }

  Widget _buildActsList() {
    if (_acts.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.description_outlined,
              size: 80,
              color: Colors.grey[400],
            ),
            const SizedBox(height: 16),
            Text(
              'Aucun ${widget.title.toLowerCase()} disponible',
              style: const TextStyle(
                fontSize: 18,
                color: Colors.grey,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      );
    }

    return RefreshIndicator(
      onRefresh: () async {
        await _loadActsByType();
      },
      color: widget.color,
      child: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: _acts.length,
        itemBuilder: (context, index) {
          final act = _acts[index];
          return _buildActCard(act);
        },
      ),
    );
  }

  Widget _buildActCard(SocialLinkModel act) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: InkWell(
        onTap: () => _navigateToActDetail(act),
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: widget.color.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: widget.color.withOpacity(0.3),
                      ),
                    ),
                    child: Text(
                      act.displayNumber,
                      style: TextStyle(
                        color: widget.color,
                        fontWeight: FontWeight.bold,
                        fontSize: 12,
                      ),
                    ),
                  ),
                  const Spacer(),
                  if (act.isFeatured)
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.accentRed.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: const [
                          Icon(
                            Icons.star,
                            size: 12,
                            color: AppColors.accentRed,
                          ),
                          SizedBox(width: 4),
                          Text(
                            'Important',
                            style: TextStyle(
                              fontSize: 10,
                              color: AppColors.accentRed,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 12),
              Text(
                act.title,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textPrimary(context),
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 8),
              Text(
                act.description,
                style: TextStyle(
                  fontSize: 14,
                  color: AppColors.textSecondary(context),
                  height: 1.4,
                ),
                maxLines: 3,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Icon(
                    Icons.location_on_outlined,
                    size: 16,
                    color: Colors.grey[600],
                  ),
                  const SizedBox(width: 4),
                  Text(
                    act.signatureLocation,
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey[600],
                    ),
                  ),
                  const Spacer(),
                  Icon(
                    Icons.access_time,
                    size: 16,
                    color: Colors.grey[600],
                  ),
                  const SizedBox(width: 4),
                  Text(
                    AppDateUtils.formatDate(DateTime.parse(act.signatureDate)),
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey[600],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildErrorWidget() {
    return CommonErrorWidget.ErrorWidget(
      message: _error ?? 'Une erreur est survenue lors du chargement des actes.',
      onRetry: _loadActsByType,
    );
  }

  void _navigateToActDetail(SocialLinkModel act) {
    Get.toNamed('/act-detail', arguments: act);
  }
}