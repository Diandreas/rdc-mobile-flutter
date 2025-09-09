import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import '../../../data/models/photo_model.dart';
import '../../blocs/photos/photos_bloc.dart';
import '../../widgets/cards/photo_card.dart';
import '../../widgets/common/loading_widget.dart';
import '../../widgets/common/error_widget.dart' as custom_error;
import '../../widgets/common/empty_widget.dart';
import '../../../core/constants/colors.dart';

class PhotosScreen extends StatefulWidget {
  const PhotosScreen({super.key});

  @override
  State<PhotosScreen> createState() => _PhotosScreenState();
}

class _PhotosScreenState extends State<PhotosScreen> {
  final RefreshController _refreshController = RefreshController();
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _loadPhotos();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _refreshController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _loadPhotos() {
    context.read<PhotosBloc>().add(LoadPhotosEvent());
  }

  void _onScroll() {
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - 200) {
      context.read<PhotosBloc>().add(LoadMorePhotosEvent());
    }
  }

  void _onRefresh() {
    context.read<PhotosBloc>().add(RefreshPhotosEvent());
    _refreshController.refreshCompleted();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Photos',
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
      body: BlocConsumer<PhotosBloc, PhotosState>(
        listener: (context, state) {
          if (state is PhotosError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message),
                backgroundColor: AppColors.errorColor(context),
              ),
            );
          }
        },
        builder: (context, state) {
          if (state is PhotosInitial || state is PhotosLoading) {
            return const LoadingWidget();
          } else if (state is PhotosError) {
            return custom_error.ErrorWidget(
              message: state.message,
              onRetry: _loadPhotos,
            );
          } else if (state is PhotosLoaded) {
            if (state.photos.isEmpty) {
              return EmptyWidget(
                message: 'Aucune photo disponible',
                icon: Icons.photo_library,
                onRetry: _loadPhotos,
              );
            }

            return SmartRefresher(
              controller: _refreshController,
              onRefresh: _onRefresh,
              enablePullDown: true,
              enablePullUp: state.hasMore,
              onLoading: () {
                context.read<PhotosBloc>().add(LoadMorePhotosEvent());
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
                    childAspectRatio: 0.85,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                  ),
                  itemCount: state.photos.length,
                  itemBuilder: (context, index) {
                    final photo = state.photos[index];
                    return AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      child: PhotoCard(
                        photo: photo,
                        onTap: () => _navigateToPhotoDetail(photo),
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
        title: const Text('Rechercher une photo'),
        content: TextField(
          decoration: const InputDecoration(
            hintText: 'Entrez votre recherche...',
            border: OutlineInputBorder(),
          ),
          onSubmitted: (query) {
            Navigator.pop(context);
            context.read<PhotosBloc>().add(SearchPhotosEvent(query: query));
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
        title: const Text('Filtrer les photos'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              title: const Text('Toutes les photos'),
              leading: Radio<String>(
                value: 'all',
                groupValue: 'all',
                onChanged: (value) {
                  Navigator.pop(context);
                  context.read<PhotosBloc>().add(LoadPhotosEvent());
                },
              ),
            ),
            ListTile(
              title: const Text('Photos en vedette'),
              leading: Radio<String>(
                value: 'featured',
                groupValue: 'all',
                onChanged: (value) {
                  Navigator.pop(context);
                  context.read<PhotosBloc>().add(LoadPhotosEvent(featured: true));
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

  void _navigateToPhotoDetail(PhotoModel photo) {
    Navigator.pushNamed(
      context,
      '/photo-detail',
      arguments: photo,
    );
  }
}
