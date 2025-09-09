import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import '../../../core/constants/colors.dart';
import '../../../data/models/photo_model.dart';
import '../../../data/models/video_model.dart';
import '../../blocs/photos/photos_bloc.dart';
import '../../blocs/videos/videos_bloc.dart';
import '../../widgets/cards/photo_card.dart';
import '../../widgets/cards/video_card.dart';
import '../../widgets/common/loading_widget.dart';
import '../../widgets/common/error_widget.dart' as custom_error;
import '../../widgets/common/empty_widget.dart';

class GalleryScreen extends StatefulWidget {
  const GalleryScreen({super.key});

  @override
  State<GalleryScreen> createState() => _GalleryScreenState();
}

class _GalleryScreenState extends State<GalleryScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background(context),
      appBar: AppBar(
        title: const Text(
          'Galerie',
          style: TextStyle(
            color: AppColors.pureWhite,
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
        backgroundColor: AppColors.primaryBlue,
        foregroundColor: AppColors.pureWhite,
        elevation: 0,
        centerTitle: true,
        bottom: TabBar(
          controller: _tabController,
          indicatorColor: AppColors.pureWhite,
          indicatorWeight: 3,
          labelColor: AppColors.pureWhite,
          unselectedLabelColor: Colors.white70,
          labelStyle: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
          tabs: const [
            Tab(
              text: 'Photos',
              icon: Icon(Icons.photo_library),
            ),
            Tab(
              text: 'Vidéos',
              icon: Icon(Icons.video_library),
            ),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          // Tab for Photos
          BlocProvider.value(
            value: context.read<PhotosBloc>()..add(const LoadPhotosEvent()),
            child: const _PhotosTabContent(),
          ),
          // Tab for Videos
          BlocProvider.value(
            value: context.read<VideosBloc>()..add(const LoadVideosEvent()),
            child: const _VideosTabContent(),
          ),
        ],
      ),
    );
  }
}

class _PhotosTabContent extends StatelessWidget {
  const _PhotosTabContent();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PhotosBloc, PhotosState>(
      builder: (context, state) {
        if (state is PhotosInitial || state is PhotosLoading) {
          return const LoadingWidget();
        } else if (state is PhotosError) {
          return custom_error.ErrorWidget(
            message: state.message,
            onRetry: () => context.read<PhotosBloc>().add(const LoadPhotosEvent()),
          );
        } else if (state is PhotosLoaded) {
          if (state.photos.isEmpty) {
            return EmptyWidget(
              message: 'Aucune photo disponible',
              icon: Icons.photo_library,
              onRetry: () => context.read<PhotosBloc>().add(const LoadPhotosEvent()),
            );
          }

          return Container(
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
                return PhotoCard(
                  photo: photo,
                  onTap: () {
                    // Navigate to photo detail if needed
                    // Navigator.pushNamed(context, '/photo-detail', arguments: photo);
                  },
                );
              },
            ),
          );
        }

        return const LoadingWidget();
      },
    );
  }
}

class _VideosTabContent extends StatelessWidget {
  const _VideosTabContent();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<VideosBloc, VideosState>(
      builder: (context, state) {
        if (state is VideosInitial || state is VideosLoading) {
          return const LoadingWidget();
        } else if (state is VideosError) {
          return custom_error.ErrorWidget(
            message: state.message,
            onRetry: () => context.read<VideosBloc>().add(const LoadVideosEvent()),
          );
        } else if (state is VideosLoaded) {
          if (state.videos.isEmpty) {
            return EmptyWidget(
              message: 'Aucune vidéo disponible',
              icon: Icons.video_library,
              onRetry: () => context.read<VideosBloc>().add(const LoadVideosEvent()),
            );
          }

          return Container(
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
                return VideoCard(
                  video: video,
                  onTap: () {
                    // Navigate to video detail if needed
                    // Navigator.pushNamed(context, '/video-detail', arguments: video);
                  },
                );
              },
            ),
          );
        }

        return const LoadingWidget();
      },
    );
  }
}
