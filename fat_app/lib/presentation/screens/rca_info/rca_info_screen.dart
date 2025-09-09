import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/constants/colors.dart';
import '../../../core/constants/app_constants.dart';
import '../../../presentation/blocs/rca_info/rca_info_bloc.dart';
import '../../../presentation/blocs/rca_info/rca_info_event.dart';
import '../../../presentation/blocs/rca_info/rca_info_state.dart';
import 'package:video_player/video_player.dart';
import 'package:chewie/chewie.dart';

class RcaInfoScreen extends StatefulWidget {
  const RcaInfoScreen({super.key});

  @override
  State<RcaInfoScreen> createState() => _RcaInfoScreenState();
}

class _RcaInfoScreenState extends State<RcaInfoScreen> {
  late VideoPlayerController _videoPlayerController1;
  ChewieController? _chewieController1;
  late VideoPlayerController _videoPlayerController2;
  ChewieController? _chewieController2;
  final PageController _pageController = PageController();
  int _currentVideoIndex = 0;

  @override
  void initState() {
    super.initState();
    context.read<RcaInfoBloc>().add(LoadRcaInfo());
    _videoPlayerController1 = VideoPlayerController.asset('assets/video/1.mp4');
    _videoPlayerController2 = VideoPlayerController.asset('assets/video/2.mp4');

        _videoPlayerController1.initialize().then((_) {
      _videoPlayerController2.initialize().then((_) {
        setState(() {
          _chewieController1 = ChewieController(
            videoPlayerController: _videoPlayerController1,
            autoPlay: false,
            looping: false,
          );
          _chewieController2 = ChewieController(
            videoPlayerController: _videoPlayerController2,
            autoPlay: false,
            looping: false,
          );
          print('Video controllers initialized successfully!'); // Added print statement
        });
      });
    });
  }

  @override
  void dispose() {
    _pageController.dispose();
    _videoPlayerController1?.dispose();
    _chewieController1?.dispose();
    _videoPlayerController2?.dispose();
    _chewieController2?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Informations RCA'),
        backgroundColor: AppColors.primaryBlue,
        foregroundColor: AppColors.pureWhite,
        elevation: 0,
      ),
      body: BlocBuilder<RcaInfoBloc, RcaInfoState>(
        builder: (context, state) {
          if (state is RcaInfoLoading) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          if (state is RcaInfoError) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.error_outline,
                    size: 64,
                    color: Colors.red[300],
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Erreur de chargement',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    state.message,
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.grey[600]),
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () {
                      context.read<RcaInfoBloc>().add(LoadRcaInfo());
                    },
                    child: const Text('Réessayer'),
                  ),
                ],
              ),
            );
          }

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildVideoCarousel(),
                const SizedBox(height: 16),
                _buildPresidentCard(),
                const SizedBox(height: 16),
                _buildCountryCard(),
                const SizedBox(height: 16),
                _buildContactCard(),
                const SizedBox(height: 16),
                _buildSocialCard(),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildVideoCarousel() {
    if (_chewieController1 == null || _chewieController2 == null) {
      return Container(
        height: 220,
        decoration: BoxDecoration(
          color: AppColors.primaryBlue.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(16),
        ),
        child: const Center(
          child: CircularProgressIndicator(
            color: AppColors.primaryBlue,
          ),
        ),
      );
    }

    return Container(
      height: 220,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: AppColors.primaryBlue.withValues(alpha: 0.2),
            blurRadius: 15,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: Stack(
          children: [
            PageView(
              controller: _pageController,
              onPageChanged: (index) {
                setState(() {
                  _currentVideoIndex = index;
                });
              },
              children: [
                _buildVideoPlayer(_chewieController1!, 'Vidéo de présentation RCA'),
                _buildVideoPlayer(_chewieController2!, 'Discours présidentiel'),
              ],
            ),
            
            // Indicateurs de page
            Positioned(
              bottom: 16,
              left: 0,
              right: 0,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  for (int i = 0; i < 2; i++)
                    Container(
                      margin: const EdgeInsets.symmetric(horizontal: 4),
                      width: 8,
                      height: 8,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: _currentVideoIndex == i
                            ? AppColors.pureWhite
                            : AppColors.pureWhite.withValues(alpha: 0.5),
                      ),
                    ),
                ],
              ),
            ),
            
            // Boutons de navigation
            Positioned(
              left: 8,
              top: 0,
              bottom: 0,
              child: Center(
                child: IconButton(
                  onPressed: _currentVideoIndex > 0 ? _previousVideo : null,
                  icon: const Icon(Icons.chevron_left),
                  style: IconButton.styleFrom(
                    backgroundColor: Colors.black.withValues(alpha: 0.3),
                    foregroundColor: AppColors.pureWhite,
                  ),
                ),
              ),
            ),
            Positioned(
              right: 8,
              top: 0,
              bottom: 0,
              child: Center(
                child: IconButton(
                  onPressed: _currentVideoIndex < 1 ? _nextVideo : null,
                  icon: const Icon(Icons.chevron_right),
                  style: IconButton.styleFrom(
                    backgroundColor: Colors.black.withValues(alpha: 0.3),
                    foregroundColor: AppColors.pureWhite,
                  ),
                ),
              ),
            ),
            
            // Titre de la vidéo
            Positioned(
              top: 16,
              left: 16,
              right: 16,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: Colors.black.withValues(alpha: 0.7),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  _currentVideoIndex == 0 
                      ? 'Présentation de la RCA' 
                      : 'Discours présidentiel',
                  style: const TextStyle(
                    color: AppColors.pureWhite,
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildVideoPlayer(ChewieController controller, String title) {
    return Container(
      width: double.infinity,
      height: double.infinity,
      child: Chewie(controller: controller),
    );
  }

  void _previousVideo() {
    if (_currentVideoIndex > 0) {
      _pageController.previousPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  void _nextVideo() {
    if (_currentVideoIndex < 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  Widget _buildPresidentCard() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 60,
                  height: 60,
                  decoration: BoxDecoration(
                    color: AppColors.primaryBlue,
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: const Icon(
                    Icons.person,
                    color: AppColors.pureWhite,
                    size: 30,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        AppConstants.presidentName,
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        AppConstants.presidentTitle,
                        style: TextStyle(
                          color: Colors.grey[600],
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            const Text(
              'Biographie',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Faustin Archange Touadéra est le Président de la République Centrafricaine depuis 2016. '
              'Il a été réélu en 2020 pour un second mandat. '
              'Ancien Premier ministre, il est connu pour ses efforts de réconciliation nationale et de développement du pays.',
              style: TextStyle(height: 1.5),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCountryCard() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 50,
                  height: 50,
                  decoration: BoxDecoration(
                    color: Colors.green,
                    borderRadius: BorderRadius.circular(25),
                  ),
                  child: const Icon(
                    Icons.flag,
                    color: AppColors.pureWhite,
                    size: 25,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        AppConstants.countryName,
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const Text(
                        'République Centrafricaine',
                        style: TextStyle(
                          color: Colors.grey,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            _buildInfoRow('Capitale', 'Bangui'),
            _buildInfoRow('Population', '~5 millions d\'habitants'),
            _buildInfoRow('Superficie', '622 984 km²'),
            _buildInfoRow('Langues officielles', 'Français, Sango'),
            _buildInfoRow('Monnaie', 'Franc CFA'),
            _buildInfoRow('Indépendance', '13 août 1960'),
          ],
        ),
      ),
    );
  }

  Widget _buildContactCard() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 50,
                  height: 50,
                  decoration: BoxDecoration(
                    color: Colors.orange,
                    borderRadius: BorderRadius.circular(25),
                  ),
                  child: const Icon(
                    Icons.contact_mail,
                    color: AppColors.pureWhite,
                    size: 25,
                  ),
                ),
                const SizedBox(width: 16),
                Text(
                  'Contact',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            _buildContactRow(Icons.email, 'Email', AppConstants.officialEmail),
            _buildContactRow(Icons.phone, 'Téléphone', AppConstants.officialPhone),
            _buildContactRow(Icons.location_on, 'Adresse', AppConstants.officialAddress),
          ],
        ),
      ),
    );
  }

  Widget _buildSocialCard() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 50,
                  height: 50,
                  decoration: BoxDecoration(
                    color: Colors.purple,
                    borderRadius: BorderRadius.circular(25),
                  ),
                  child: const Icon(
                    Icons.share,
                    color: AppColors.pureWhite,
                    size: 25,
                  ),
                ),
                const SizedBox(width: 16),
                Text(
                  'Réseaux sociaux',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            _buildSocialRow(Icons.facebook, 'Facebook', 'PresidenceCentrafricaine'),
            _buildSocialRow(Icons.alternate_email, 'Twitter', '@PresidenceCF'),
            _buildSocialRow(Icons.play_circle, 'YouTube', '@PresidenceCentrafricaine'),
            _buildSocialRow(Icons.camera_alt, 'Instagram', '@presidencecf'),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 120,
            child: Text(
              '$label:',
              style: const TextStyle(fontWeight: FontWeight.w500),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: TextStyle(color: Colors.grey[600]),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildContactRow(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Icon(icon, size: 20, color: Colors.grey[600]),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: const TextStyle(
                    fontWeight: FontWeight.w500,
                    fontSize: 12,
                  ),
                ),
                Text(
                  value,
                  style: TextStyle(
                    color: Colors.grey[600],
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSocialRow(IconData icon, String platform, String handle) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Icon(icon, size: 20, color: Colors.grey[600]),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  platform,
                  style: const TextStyle(
                    fontWeight: FontWeight.w500,
                    fontSize: 12,
                  ),
                ),
                Text(
                  handle,
                  style: TextStyle(
                    color: Colors.grey[600],
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}