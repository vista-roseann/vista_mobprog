
import 'package:flutter/material.dart';
import '../constants.dart';
import '../widgets/custom_button.dart';
import '../widgets/post_card.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;

  bool _isFollowing = false;
  int _followers = 1250;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  void _toggleFollow() {
    setState(() {
      _isFollowing = !_isFollowing;
      _followers += _isFollowing ? 1 : -1;
    });
  }

  // PROFILE HEADER
  Widget _profileHeader() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Cover Photo and Profile Picture
        Stack(
          clipBehavior: Clip.none,
          alignment: Alignment.bottomLeft,
          children: [
            Image.asset(
              'assets/images/wallpaper.png',
              width: double.infinity,
              height: 170,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => Container(
                height: 170,
                color: AppColors.secondary,
              ),
            ),
            Positioned(
              left: 16,
              bottom: -42,
              child: Container(
                padding: const EdgeInsets.all(4),
                decoration: const BoxDecoration(
                  color: AppColors.white,
                  shape: BoxShape.circle,
                ),
                child: const CircleAvatar(
                  radius: 48,
                  backgroundColor: AppColors.lightGrey,
                  backgroundImage: AssetImage(
                    'assets/icons/pfp1.png',
                  ),
                ),
              ),
            ),
          ],
        ),

        const SizedBox(height: 50),

        // Profile Name
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 16),
          child: Text(
            'Roseann Mae Vista',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),

        // Followers and Following
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 14),
          child: Row(
            children: [
              _ProfileCount(
                count: _followers.toString(),
                label: 'Followers',
              ),
              const SizedBox(width: 22),
              const _ProfileCount(
                count: '580',
                label: 'Following',
              ),
            ],
          ),
        ),

        // Follow and Message Buttons
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            children: [
              Expanded(
                child: CustomButton(
                  label: _isFollowing ? 'Following' : 'Follow',
                  icon: _isFollowing
                      ? Icons.check
                      : Icons.person_add_alt_1,
                  backgroundColor: _isFollowing
                      ? AppColors.lightGrey
                      : AppColors.primary,
                  foregroundColor: _isFollowing
                      ? AppColors.black
                      : AppColors.white,
                  onPressed: _toggleFollow,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: CustomButton(
                  label: 'Message',
                  icon: Icons.message_outlined,
                  backgroundColor: AppColors.lightGrey,
                  foregroundColor: AppColors.black,
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Message button tapped'),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: 12),
      ],
    );
  }

  // POSTS TAB
  Widget _postsTab() {
    return ListView(
      padding: const EdgeInsets.only(top: 8),
      children: const [
        NewsFeedCard(
          authorName: 'Roseann Mae Vista',
          date: 'November 30',
          text: '^_^',
          likes: 50,
          avatarAsset: 'assets/icons/pfp1.png',
          imageAsset: 'assets/images/logo.png',
        ),
        NewsFeedCard(
          authorName: 'Roseann Mae Vista',
          date: 'November 24',
          text: 'A little moment worth remembering. ✨',
          likes: 86,
          avatarAsset: 'assets/icons/pfp1.png',
          imageAsset: 'assets/images/wallpaper.png',
        ),
      ],
    );
  }

  // ABOUT TAB
  Widget _aboutTab() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: const [
        _AboutItem(
          icon: Icons.school_outlined,
          title: 'Education',
          value: 'BSIT – Mobile and Web Application',
        ),
        _AboutItem(
          icon: Icons.location_on_outlined,
          title: 'Lives in',
          value: 'Manila, Philippines',
        ),
        _AboutItem(
          icon: Icons.interests_outlined,
          title: 'Interests',
          value: 'Gaming, music, jigsaw puzzles, and cross-stitch',
        ),
        _AboutItem(
          icon: Icons.favorite_border,
          title: 'About me',
          value:
              'Enjoying new experiences, learning, and creating memories.',
        ),
      ],
    );
  }

  // PHOTOS TAB
  Widget _photosTab() {
    return GridView.count(
      padding: const EdgeInsets.all(4),
      crossAxisCount: 3,
      crossAxisSpacing: 4,
      mainAxisSpacing: 4,
      children: const [
        _PhotoTile(
          asset: 'assets/images/post_image.png',
        ),
        _PhotoTile(
          asset: 'assets/images/wallpaper.png',
        ),
        _PhotoTile(
          asset: 'assets/images/logo.png',
        ),
        _PhotoTile(
          url:
              'https://images.unsplash.com/photo-1470252649378-9c29740c9fa8?w=500',
        ),
        _PhotoTile(
          url:
              'https://images.unsplash.com/photo-1490730141103-6cac27aaab94?w=500',
        ),
        _PhotoTile(
          url:
              'https://images.unsplash.com/photo-1500530855697-b586d89ba3ee?w=500',
        ),
      ],
    );
  }

  // MAIN PROFILE SCREEN
  @override
  Widget build(BuildContext context) {
    return NestedScrollView(
      headerSliverBuilder: (context, innerBoxIsScrolled) {
        return [
          // Scrollable Profile Header
          SliverToBoxAdapter(
            child: _profileHeader(),
          ),

          // Pinned Tab Bar
          SliverPersistentHeader(
            pinned: true,
            delegate: _ProfileTabBarDelegate(
              TabBar(
                controller: _tabController,
                labelColor: AppColors.primary,
                unselectedLabelColor: AppColors.grey,
                indicatorColor: AppColors.primary,
                tabs: const [
                  Tab(text: 'Posts'),
                  Tab(text: 'About'),
                  Tab(text: 'Photos'),
                ],
              ),
            ),
          ),
        ];
      },

      // Tab Contents
      body: TabBarView(
        controller: _tabController,
        children: [
          _postsTab(),
          _aboutTab(),
          _photosTab(),
        ],
      ),
    );
  }
}

// PINNED TAB BAR DELEGATE
class _ProfileTabBarDelegate extends SliverPersistentHeaderDelegate {
  final TabBar tabBar;

  _ProfileTabBarDelegate(this.tabBar);

  @override
  double get minExtent => tabBar.preferredSize.height;

  @override
  double get maxExtent => tabBar.preferredSize.height;

  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) {
    return Container(
      color: AppColors.white,
      child: tabBar,
    );
  }

  @override
  bool shouldRebuild(_ProfileTabBarDelegate oldDelegate) {
    return oldDelegate.tabBar != tabBar;
  }
}

// PROFILE FOLLOWERS AND FOLLOWING
class _ProfileCount extends StatelessWidget {
  const _ProfileCount({
    required this.count,
    required this.label,
  });

  final String count;
  final String label;

  @override
  Widget build(BuildContext context) {
    return RichText(
      text: TextSpan(
        style: const TextStyle(
          color: AppColors.black,
          fontSize: 14,
        ),
        children: [
          TextSpan(
            text: '$count ',
            style: const TextStyle(
              fontWeight: FontWeight.bold,
            ),
          ),
          TextSpan(text: label),
        ],
      ),
    );
  }
}

// ABOUT INFORMATION ITEM
class _AboutItem extends StatelessWidget {
  const _AboutItem({
    required this.icon,
    required this.title,
    required this.value,
  });

  final IconData icon;
  final String title;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 18),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            icon,
            color: AppColors.primary,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: AppColors.grey,
                    fontSize: 12,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  value,
                  style: const TextStyle(
                    color: AppColors.black,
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

// PHOTOS GRID TILE
class _PhotoTile extends StatelessWidget {
  const _PhotoTile({
    this.asset,
    this.url,
  });

  final String? asset;
  final String? url;

  @override
  Widget build(BuildContext context) {
    final path = asset?.trim() ?? '';
    final network = url?.trim() ?? '';

    if (path.isEmpty && network.isEmpty) {
      return _fallback();
    }

    final image = path.isNotEmpty
        ? Image.asset(
            path,
            fit: BoxFit.cover,
            errorBuilder: (_, __, ___) => _fallback(),
          )
        : Image.network(
            network,
            fit: BoxFit.cover,
            errorBuilder: (_, __, ___) => _fallback(),
          );

    return ClipRRect(
      borderRadius: BorderRadius.circular(4),
      child: SizedBox.expand(
        child: image,
      ),
    );
  }

  Widget _fallback() {
    return Container(
      color: AppColors.lightGrey,
      child: const Icon(
        Icons.image_not_supported,
        color: AppColors.grey,
      ),
    );
  }
}
