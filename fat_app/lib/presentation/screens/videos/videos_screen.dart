import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import '../../../data/models/video_model.dart';
import '../../blocs/videos/videos_bloc.dart';
import '../../widgets/cards/video_card.dart';
import '../../widgets/common/loading_widget.dart';
import '../../widgets/common/error_widget.dart' as custom_error;
import '../../widgets/common/empty_widget.dart';
import '../../../core/constants/colors.dart';

class VideosScreen extends StatefulWidget {
  const VideosScreen({super.key});

  @override
  State<VideosScreen> createState() => _VideosScreenState();
}

class _VideosScreenState extends State<VideosScreen> {
  final RefreshController _refreshController = RefreshController();
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _loadVideos();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _refreshController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _loadVideos() {
    context.read<VideosBloc>().add(LoadVideosEvent());
  }

  void _onScroll() {
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - 200) {
      context.read<VideosBloc>().add(LoadMoreVideosEvent());
    }
  }

  void _onRefresh() {
    context.read<VideosBloc>().add(RefreshVideosEvent());
    _refreshController.refreshCompleted();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Vidéos',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
        backgroundColor: AppColors.primaryBlue,
        foregroundColor: AppColors.pureWhite,
        elevation: 0,
        centerTitle: true,
        actions: [
          Container(
            margin: const EdgeInsets.only(right: 8),
            child: IconButton(
              icon: const Icon(Icons.search),
              onPressed: () => _showSearchDialog(),
              style: IconButton.styleFrom(
                backgroundColor: Colors.white.withOpacity(0.1),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
          ),
          Container(
            margin: const EdgeInsets.only(right: 12),
            child: IconButton(
              icon: const Icon(Icons.filter_list),
              onPressed: () => _showFilterDialog(),
              style: IconButton.styleFrom(
                backgroundColor: Colors.white.withOpacity(0.1),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
          ),
        ],
      ),
      body: BlocConsumer<VideosBloc, VideosState>(
        listener: (context, state) {
          if (state is VideosError) {
            String errorMessage = state.message;
            if (errorMessage.contains('does not exist')) {
              errorMessage = 'Cette fonctionnalité est actuellement indisponible. Une mise à jour du serveur est nécessaire.';
            }
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(errorMessage),
                backgroundColor: AppColors.errorColor(context),
                duration: const Duration(seconds: 5),
                action: SnackBarAction(
                  label: 'OK',
                  textColor: AppColors.pureWhite,
                  onPressed: () {
                    ScaffoldMessenger.of(context).hideCurrentSnackBar();
                  },
                ),
              ),
            );
          }
        },
        builder: (context, state) {
          if (state is VideosInitial || state is VideosLoading) {
            return const LoadingWidget();
          } else if (state is VideosError) {
            return custom_error.ErrorWidget(
              message: state.message,
              onRetry: _loadVideos,
            );
          } else if (state is VideosLoaded) {
            if (state.videos.isEmpty) {
              return EmptyWidget(
                message: 'Aucune vidéo disponible',
                icon: Icons.video_library,
                onRetry: _loadVideos,
              );
            }

            return SmartRefresher(
              controller: _refreshController,
              onRefresh: _onRefresh,
              enablePullDown: true,
              enablePullUp: state.hasMore,
              onLoading: () {
                context.read<VideosBloc>().add(LoadMoreVideosEvent());
              },
              child: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      AppColors.background(context),
                      AppColors.background(context).withOpacity(0.8),
                    ],
                  ),
                ),
                child: GridView.builder(
                  controller: _scrollController,
                  padding: const EdgeInsets.all(16),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    childAspectRatio: 0.75,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                  ),
                  itemCount: state.videos.length,
                  itemBuilder: (context, index) {
                    final video = state.videos[index];
                    return AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      child: VideoCard(
                        video: video,
                        onTap: () => _navigateToVideoDetail(video),
                      ),
                    );
                  },
                ),
              ),
            );
          }

          return const LoadingWidget();
        },
      ),
    );
  }

  void _showSearchDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Rechercher une vidéo'),
        content: TextField(
          decoration: const InputDecoration(
            hintText: 'Entrez votre recherche...',
            border: OutlineInputBorder(),
          ),
          onSubmitted: (query) {
            Navigator.pop(context);
            context.read<VideosBloc>().add(SearchVideosEvent(query: query));
          },
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Annuler'),
          ),
          ElevatedButton(
            onPressed: () {
              // Handle search
              Navigator.pop(context);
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
        title: const Text('Filtrer les vidéos'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              title: const Text('Toutes les vidéos'),
              leading: Radio<String>(
                value: 'all',
                groupValue: 'all',
                onChanged: (value) {
                  Navigator.pop(context);
                  context.read<VideosBloc>().add(LoadVideosEvent());
                },
              ),
            ),
            ListTile(
              title: const Text('Vidéos en vedette'),
              leading: Radio<String>(
                value: 'featured',
                groupValue: 'all',
                onChanged: (value) {
                  Navigator.pop(context);
                  context.read<VideosBloc>().add(LoadVideosEvent(featured: true));
                },
              ),
            ),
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

  void _navigateToVideoDetail(VideoModel video) {
    Navigator.pushNamed(
      context,
      '/video-detail',
      arguments: video,
    );
  }
}
