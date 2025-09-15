import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:share_plus/share_plus.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../../data/models/news_model.dart';
import '../../../core/constants/colors.dart';
import '../../../core/utils/date_utils.dart';
import '../../widgets/common/loading_widget.dart';
import '../../blocs/news/news_detail_bloc.dart';

class NewsDetailScreen extends StatefulWidget {
  final NewsModel news;

  const NewsDetailScreen({
    super.key,
    required this.news,
  });

  @override
  State<NewsDetailScreen> createState() => _NewsDetailScreenState();
}

class _NewsDetailScreenState extends State<NewsDetailScreen> {
  bool _isFavorite = false;
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    // Charger les détails complets de l'actualité
    context.read<NewsDetailBloc>().add(LoadNewsDetailsEvent(id: widget.news.id));
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocBuilder<NewsDetailBloc, NewsDetailState>(
        builder: (context, state) {
          if (state is NewsDetailsLoading) {
            return const LoadingWidget();
          }
          
          NewsModel newsDetail = widget.news;
          if (state is NewsDetailsLoaded) {
            newsDetail = state.news;
          }

          return CustomScrollView(
            controller: _scrollController,
            slivers: [
              _buildSliverAppBar(context, newsDetail),
              SliverToBoxAdapter(
                child: _buildContent(context, newsDetail),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildSliverAppBar(BuildContext context, NewsModel news) {
    // Certains CDNs exigent des en-têtes navigateurs pour autoriser le hotlinking
    final Map<String, String> httpHeaders = {
      'User-Agent':
          'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/124.0 Safari/537.36',
      'Accept': 'image/avif,image/webp,image/apng,image/*,*/*;q=0.8',
      'Referer': 'https://www.google.com/',
      'Accept-Language': 'fr-FR,fr;q=0.9,en-US;q=0.8,en;q=0.7',
      'Connection': 'keep-alive',
    };

    return SliverAppBar(
      expandedHeight: 300,
      pinned: true,
      backgroundColor: AppColors.primaryBlue,
      foregroundColor: AppColors.pureWhite,
      flexibleSpace: FlexibleSpaceBar(
        background: Stack(
          fit: StackFit.expand,
          children: [
            // Image de fond
            if (news.imageUrl != null && news.imageUrl!.isNotEmpty)
              CachedNetworkImage(
                imageUrl: news.imageUrl!,
                fit: BoxFit.cover,
                httpHeaders: httpHeaders,
                placeholder: (context, url) => Container(
                  color: AppColors.border(context),
                  child: const Center(
                    child: CircularProgressIndicator(
                      color: AppColors.primaryBlue,
                    ),
                  ),
                ),
                errorWidget: (context, url, error) => Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        AppColors.primaryBlue,
                        AppColors.lightBlue,
                      ],
                    ),
                  ),
                  child: const Center(
                    child: Icon(
                      Icons.newspaper,
                      size: 80,
                      color: AppColors.pureWhite,
                    ),
                  ),
                ),
              )
            else
              Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      AppColors.primaryBlue,
                      AppColors.lightBlue,
                    ],
                  ),
                ),
                child: const Center(
                  child: Icon(
                    Icons.newspaper,
                    size: 80,
                    color: AppColors.pureWhite,
                  ),
                ),
              ),
            
            // Overlay gradient
            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.transparent,
                    Colors.black.withOpacity(0.7),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      actions: [
        IconButton(
          icon: Icon(_isFavorite ? Icons.favorite : Icons.favorite_border),
          onPressed: _toggleFavorite,
          style: IconButton.styleFrom(
            backgroundColor: Colors.black.withOpacity(0.3),
            foregroundColor: AppColors.pureWhite,
          ),
        ),
        IconButton(
          icon: const Icon(Icons.share),
          onPressed: () => _shareNews(news),
          style: IconButton.styleFrom(
            backgroundColor: Colors.black.withOpacity(0.3),
            foregroundColor: AppColors.pureWhite,
          ),
        ),
        const SizedBox(width: 8),
      ],
    );
  }

  Widget _buildContent(BuildContext context, NewsModel news) {
    return Container(
      color: AppColors.background(context),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // En-tête de l'article
          _buildHeader(context, news),
          
          // Contenu principal
          _buildMainContent(context, news),
          
          // Articles similaires
          _buildRelatedNews(context),
          
          const SizedBox(height: 100),
        ],
      ),
    );
  }

  Widget _buildHeader(BuildContext context, NewsModel news) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.cardBackground(context),
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Catégorie et date
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: AppColors.primaryBlue,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  news.category.name,
                  style: const TextStyle(
                    color: AppColors.pureWhite,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              const Spacer(),
              Text(
                AppDateUtils.formatDate(DateTime.parse(news.publishedAt ?? news.createdAt)),
                style: TextStyle(
                  color: AppColors.textLight(context),
                  fontSize: 12,
                ),
              ),
            ],
          ),
          
          const SizedBox(height: 16),
          
          // Titre
          Text(
            news.title,
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
              color: AppColors.textPrimary(context),
              fontWeight: FontWeight.bold,
              height: 1.3,
            ),
          ),
          
          const SizedBox(height: 12),
          
          // Résumé/Excerpt
          if (news.excerpt.isNotEmpty) ...[
            Text(
              news.excerpt,
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                color: AppColors.textSecondary(context),
                height: 1.5,
                fontStyle: FontStyle.italic,
              ),
            ),
            const SizedBox(height: 20),
          ],
          
          // Métadonnées
          Row(
            children: [
              Icon(
                Icons.visibility,
                size: 16,
                color: AppColors.textLight(context),
              ),
              const SizedBox(width: 4),
              Text(
                '${news.viewsCount ?? 0} vues',
                style: TextStyle(
                  color: AppColors.textLight(context),
                  fontSize: 12,
                ),
              ),
              const SizedBox(width: 16),
              Icon(
                Icons.access_time,
                size: 16,
                color: AppColors.textLight(context),
              ),
              const SizedBox(width: 4),
              Text(
                AppDateUtils.timeAgo(DateTime.parse(news.publishedAt ?? news.createdAt)),
                style: TextStyle(
                  color: AppColors.textLight(context),
                  fontSize: 12,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildMainContent(BuildContext context, NewsModel news) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.cardBackground(context),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: AppColors.primaryBlue.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Contenu principal
          Html(
            data: news.content,
            style: {
              "body": Style(
                margin: Margins.zero,
                padding: HtmlPaddings.zero,
                fontSize: FontSize(16),
                lineHeight: LineHeight(1.6),
                color: AppColors.textPrimary(context),
              ),
              "p": Style(
                margin: Margins.only(bottom: 16),
              ),
              "h1, h2, h3, h4, h5, h6": Style(
                color: AppColors.primaryBlue,
                fontWeight: FontWeight.bold,
                margin: Margins.only(top: 20, bottom: 12),
              ),
              "a": Style(
                color: AppColors.primaryBlue,
                textDecoration: TextDecoration.underline,
              ),
              "blockquote": Style(
                border: Border(left: BorderSide(color: AppColors.primaryBlue, width: 4)),
                padding: HtmlPaddings.only(left: 16),
                margin: Margins.symmetric(vertical: 16),
                backgroundColor: AppColors.background(context),
              ),
            },
          ),
          
          const SizedBox(height: 24),
          
          // Tags (si disponibles)
          if (news.tags != null && news.tags!.isNotEmpty) ...[
            Text(
              'Tags:',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: AppColors.textPrimary(context),
              ),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: news.tags!.map((tag) => Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: AppColors.background(context),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: AppColors.border(context)),
                ),
                child: Text(
                  tag,
                  style: TextStyle(
                    color: AppColors.textSecondary(context),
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

  Widget _buildRelatedNews(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Actualités similaires',
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
              color: AppColors.textPrimary(context),
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),
          // Placeholder pour les actualités similaires
          Container(
            height: 200,
            decoration: BoxDecoration(
              color: AppColors.cardBackground(context),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: AppColors.border(context)),
            ),
            child: Center(
              child: Text(
                'Actualités similaires\n(À implémenter)',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: AppColors.textLight(context),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _toggleFavorite() {
    setState(() {
      _isFavorite = !_isFavorite;
    });
    
    // Afficher un message
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(_isFavorite 
          ? 'Ajouté aux favoris' 
          : 'Retiré des favoris'
        ),
        backgroundColor: _isFavorite ? AppColors.successColor(context) : AppColors.warningColor(context),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  void _shareNews(NewsModel news) {
    Share.share(
      '${news.title}\n\n${news.excerpt}\n\nLire plus sur l\'application officielle du Président RCA',
      subject: news.title,
    );
  }
}