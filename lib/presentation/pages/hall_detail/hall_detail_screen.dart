import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../blocs/hall_detail/hall_detail_bloc.dart';
import '../../../core/constants/app_colors.dart';
import '../../../data/models/hall_model.dart';
import '../../../data/models/comment_model.dart';
import '../../../data/models/service_model.dart';
import '../../widgets/cached_image.dart';
import '../../widgets/rating_stars.dart';
import '../../widgets/price_tag.dart';
import 'widgets/widgets.dart';

// Custom Error State for hall detail
class _HallDetailErrorState extends StatelessWidget {
  final String message;
  final VoidCallback? onRetry;
  
  const _HallDetailErrorState({
    required this.message,
    this.onRetry,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.error_outline,
                size: 64,
                color: AppColors.error.withOpacity(0.7),
              ),
              const SizedBox(height: 16),
              Text(
                'Xatolik yuz berdi',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textPrimary,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                message,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 14,
                  color: AppColors.textSecondary,
                ),
              ),
              if (onRetry != null) ...[
                const SizedBox(height: 24),
                ElevatedButton.icon(
                  onPressed: onRetry,
                  icon: const Icon(Icons.refresh),
                  label: const Text('Qayta urinish'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    foregroundColor: Colors.white,
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

/// Premium Hall Detail Screen with collapsing app bar and all features
class HallDetailScreen extends StatefulWidget {
  final int hallId;

  const HallDetailScreen({
    super.key,
    required this.hallId,
  });

  @override
  State<HallDetailScreen> createState() => _HallDetailScreenState();
}

class _HallDetailScreenState extends State<HallDetailScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final ScrollController _scrollController = ScrollController();
  double _headerOpacity = 1.0;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    context.read<HallDetailBloc>().add(LoadHallDetail(widget.hallId));
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _tabController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    final offset = _scrollController.offset;
    setState(() {
      _headerOpacity = (1 - offset / 200).clamp(0.0, 1.0);
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HallDetailBloc, HallDetailState>(
      builder: (context, state) {
        if (state is HallDetailLoading) {
          return const Scaffold(
            body: Center(
              child: CircularProgressIndicator(color: AppColors.primary),
            ),
          );
        }

        if (state is HallDetailError) {
          return _HallDetailErrorState(
            message: state.message,
            onRetry: () {
              context.read<HallDetailBloc>().add(LoadHallDetail(widget.hallId));
            },
          );
        }

        if (state is HallDetailLoaded) {
          return _buildContent(state);
        }

        return const Scaffold(
          body: Center(child: Text('Ma\'lumot yuklanmoqda...')),
        );
      },
    );
  }

  Widget _buildContent(HallDetailLoaded state) {
    final hall = state.hall;
    return Scaffold(
      body: Stack(
        children: [
          // Main content
          CustomScrollView(
            controller: _scrollController,
            slivers: [
              // Image Gallery with Collapsing AppBar
              SliverAppBar(
                expandedHeight: 300,
                pinned: true,
                stretch: true,
                backgroundColor: AppColors.primary,
                leading: _OpacityBackButton(opacity: _headerOpacity),
                actions: [
                  _OpacityActionButton(
                    opacity: _headerOpacity,
                    icon: Icons.share_outlined,
                    onTap: () => _shareHall(hall),
                  ),
                  _OpacityActionButton(
                    opacity: _headerOpacity,
                    icon: state.isFavorite
                        ? Icons.favorite
                        : Icons.favorite_border,
                    iconColor: state.isFavorite ? AppColors.error : Colors.white,
                    onTap: () {
                      context.read<HallDetailBloc>().add(ToggleFavoriteDetail(widget.hallId));
                    },
                  ),
                ],
                flexibleSpace: FlexibleSpaceBar(
                  background: HallImageGallery(
                    photos: hall.photos ?? [],
                    onPhotoTap: (index) => _showFullGallery(index),
                  ),
                ),
              ),
              // Content
              SliverToBoxAdapter(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Basic Info Card
                    HallInfoHeader(
                      hall: hall,
                      onLocationTap: () => _openMap(hall),
                    ),
                    // Quick Stats
                    QuickStatsRow(hall: hall),
                    const Divider(height: 32),
                    // Tab Bar
                    TabBar(
                      controller: _tabController,
                      labelColor: AppColors.primary,
                      unselectedLabelColor: AppColors.textSecondary,
                      indicatorColor: AppColors.primary,
                      tabs: const [
                        Tab(text: 'Tavsif'),
                        Tab(text: 'Xizmatlar'),
                        Tab(text: 'Izohlar'),
                      ],
                    ),
                  ],
                ),
              ),
              // Tab content
              SliverFillRemaining(
                child: TabBarView(
                  controller: _tabController,
                  children: [
                    // Description Tab
                    _DescriptionTab(hall: hall),
                    // Services Tab
                    _ServicesTab(services: hall.services ?? []),
                    // Reviews Tab
                    _ReviewsTab(
                      comments: state.comments,
                      onAddReview: () => _showAddReviewDialog(),
                    ),
                  ],
                ),
              ),
              // Bottom spacing for booking bar
              const SliverToBoxAdapter(
                child: SizedBox(height: 100),
              ),
            ],
          ),
          // Sticky Booking Bar
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: StickyBookingBar(
              hall: hall,
              onBookTap: () => context.push('/booking/${hall.id}'),
              onCallTap: () => _callHall(hall),
            ),
          ),
        ],
      ),
    );
  }

  void _shareHall(HallModel hall) {
    Clipboard.setData(ClipboardData(text: '${hall.name} - Bu zallni ko\'ring!'));
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Havola nusxalandi!')),
    );
  }

  void _openMap(HallModel hall) {
    // Open maps with hall coordinates
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('${hall.address ?? "Manzil"} xaritada ochilmoqda...')),
    );
  }

  void _callHall(HallModel hall) {
    // Call hall phone number
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('${hall.phone ?? ""} raqamiga qo\'ng\'iroq qilish...')),
    );
  }

  void _showFullGallery(int initialIndex) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => _FullGalleryScreen(
          photos: context.read<HallDetailBloc>().state is HallDetailLoaded
              ? (context.read<HallDetailBloc>().state as HallDetailLoaded).hall.photos ?? []
              : [],
          initialIndex: initialIndex,
        ),
      ),
    );
  }

  void _showAddReviewDialog() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => const _AddReviewSheet(),
    );
  }
}

class _OpacityBackButton extends StatelessWidget {
  final double opacity;

  const _OpacityBackButton({required this.opacity});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Colors.black.withValues(alpha: 0.3 * opacity + 0.3),
        shape: BoxShape.circle,
      ),
      child: IconButton(
        icon: Icon(
          Icons.arrow_back,
          color: Colors.white.withValues(alpha: opacity),
        ),
        onPressed: () => Navigator.pop(context),
      ),
    );
  }
}

class _OpacityActionButton extends StatelessWidget {
  final double opacity;
  final IconData icon;
  final Color? iconColor;
  final VoidCallback onTap;

  const _OpacityActionButton({
    required this.opacity,
    required this.icon,
    this.iconColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Colors.black.withValues(alpha: 0.3 * opacity + 0.3),
        shape: BoxShape.circle,
      ),
      child: IconButton(
        icon: Icon(
          icon,
          color: iconColor?.withValues(alpha: opacity) ?? Colors.white.withValues(alpha: opacity),
        ),
        onPressed: onTap,
      ),
    );
  }
}

class _DescriptionTab extends StatelessWidget {
  final HallModel hall;

  const _DescriptionTab({required this.hall});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Tavsif',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            hall.description ?? 'Tavsif mavjud emas.',
            style: TextStyle(
              fontSize: 14,
              color: AppColors.textSecondary,
              height: 1.6,
            ),
          ),
          if (hall.address != null) ...[
            const SizedBox(height: 24),
            const Text(
              'Manzil',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Icon(Icons.location_on, color: AppColors.primary, size: 20),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    hall.address!,
                    style: TextStyle(
                      fontSize: 14,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ),
              ],
            ),
          ],
          if (hall.phone != null) ...[
            const SizedBox(height: 16),
            Row(
              children: [
                Icon(Icons.phone, color: AppColors.primary, size: 20),
                const SizedBox(width: 8),
                Text(
                  hall.phone!,
                  style: const TextStyle(
                    fontSize: 14,
                    color: AppColors.primary,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}

class _ServicesTab extends StatelessWidget {
  final List<ServiceModel> services;

  const _ServicesTab({required this.services});

  @override
  Widget build(BuildContext context) {
    if (services.isEmpty) {
      return const Center(
        child: Text('Xizmatlar mavjud emas'),
      );
    }

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Qo\'shimcha xizmatlar',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              childAspectRatio: 3,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
            ),
            itemCount: services.length,
            itemBuilder: (context, index) {
              final service = services[index];
              return Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: AppColors.border),
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.check_circle,
                      color: AppColors.success,
                      size: 20,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        service.name ?? 'Xizmat',
                        style: const TextStyle(fontSize: 14),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

class _ReviewsTab extends StatelessWidget {
  final List<CommentModel> comments;
  final VoidCallback onAddReview;

  const _ReviewsTab({
    required this.comments,
    required this.onAddReview,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Izohlar',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              TextButton.icon(
                onPressed: onAddReview,
                icon: const Icon(Icons.edit, size: 18),
                label: const Text('Izoh qoldirish'),
              ),
            ],
          ),
          const SizedBox(height: 12),
          if (comments.isEmpty)
            const Center(
              child: Padding(
                padding: EdgeInsets.all(32),
                child: Text('Hali izohlar yo\'q'),
              ),
            )
          else
            ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: comments.length,
              separatorBuilder: (context, index) => const SizedBox(height: 16),
              itemBuilder: (context, index) {
                final comment = comments[index];
                return _ReviewCard(comment: comment);
              },
            ),
        ],
      ),
    );
  }
}

class _ReviewCard extends StatelessWidget {
  final CommentModel comment;

  const _ReviewCard({required this.comment});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(12),
        boxShadow: const [
          BoxShadow(
            color: AppColors.shadow,
            blurRadius: 4,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              AvatarImage(
                imageUrl: comment.user?.photo,
                name: comment.user?.name ?? 'Foydalanuvchi',
                size: 40,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      comment.user?.name ?? 'Foydalanuvchi',
                      style: const TextStyle(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Row(
                      children: [
                        RatingStars(
                          rating: comment.rating?.toDouble() ?? 0,
                          size: 14,
                          showValue: false,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          _formatDate(comment.createdAt),
                          style: TextStyle(
                            fontSize: 12,
                            color: AppColors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
          if (comment.content != null) ...[
            const SizedBox(height: 12),
            Text(
              comment.content!,
              style: TextStyle(
                fontSize: 14,
                color: AppColors.textSecondary,
                height: 1.5,
              ),
            ),
          ],
        ],
      ),
    );
  }

  String _formatDate(DateTime? date) {
    if (date == null) return '';
    return '${date.day}/${date.month}/${date.year}';
  }
}

class _AddReviewSheet extends StatefulWidget {
  const _AddReviewSheet();

  @override
  State<_AddReviewSheet> createState() => _AddReviewSheetState();
}

class _AddReviewSheetState extends State<_AddReviewSheet> {
  final _commentController = TextEditingController();
  double _rating = 5;

  @override
  void dispose() {
    _commentController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        left: 20,
        right: 20,
        top: 20,
        bottom: MediaQuery.of(context).viewInsets.bottom + 20,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Izoh qoldirish',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 20),
          const Text('Reyting:'),
          const SizedBox(height: 8),
          Center(
            child: InteractiveRatingStars(
              initialRating: _rating,
              size: 40,
              onRatingChanged: (rating) {
                setState(() => _rating = rating);
              },
            ),
          ),
          const SizedBox(height: 20),
          TextField(
            controller: _commentController,
            maxLines: 4,
            decoration: InputDecoration(
              hintText: 'Izohingizni yozing...',
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
          const SizedBox(height: 20),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                context.read<HallDetailBloc>().add(AddReview(
                  rating: _rating,
                  content: _commentController.text,
                ));
                Navigator.pop(context);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text('Yuborish'),
            ),
          ),
        ],
      ),
    );
  }
}

class _FullGalleryScreen extends StatefulWidget {
  final List photos;
  final int initialIndex;

  const _FullGalleryScreen({
    required this.photos,
    required this.initialIndex,
  });

  @override
  State<_FullGalleryScreen> createState() => _FullGalleryScreenState();
}

class _FullGalleryScreenState extends State<_FullGalleryScreen> {
  late PageController _pageController;
  late int _currentIndex;

  @override
  void initState() {
    super.initState();
    _currentIndex = widget.initialIndex;
    _pageController = PageController(initialPage: widget.initialIndex);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.close, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          '${_currentIndex + 1}/${widget.photos.length}',
          style: const TextStyle(color: Colors.white),
        ),
      ),
      body: PageView.builder(
        controller: _pageController,
        itemCount: widget.photos.length,
        onPageChanged: (index) {
          setState(() => _currentIndex = index);
        },
        itemBuilder: (context, index) {
          final photo = widget.photos[index];
          return InteractiveViewer(
            child: Center(
              child: CachedImage(
                imageUrl: photo.image ?? photo.toString(),
                fit: BoxFit.contain,
              ),
            ),
          );
        },
      ),
    );
  }
}
