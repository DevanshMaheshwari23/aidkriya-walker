import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/services/storage_service.dart';
import '../../../../routes/route_names.dart';
import '../../../profile/presentation/providers/profile_provider.dart';
import '../../../walk_request/presentation/providers/walk_request_provider.dart';
import '../../../tracking/presentation/providers/tracking_provider.dart';
import '../widgets/quick_stats_widget.dart';
import '../widgets/active_walk_card.dart';
import '../widgets/walk_history_card.dart';

class WandererHomeScreen extends StatefulWidget {
  const WandererHomeScreen({Key? key}) : super(key: key);

  @override
  State<WandererHomeScreen> createState() => _WandererHomeScreenState();
}

class _WandererHomeScreenState extends State<WandererHomeScreen> {
  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    final userId = StorageService.getUserId()!;
    final profileProvider = context.read<ProfileProvider>();
    final walkRequestProvider = context.read<WalkRequestProvider>();
    
    await Future.wait([
      profileProvider.getProfile(userId),
      walkRequestProvider.fetchWalkHistory(userId),
    ]);
  }

  void _startNewWalk() {
    context.push(RouteNames.createWalkRequest);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: _loadData,
          child: Consumer3<ProfileProvider, WalkRequestProvider, TrackingProvider>(
            builder: (context, profileProvider, walkProvider, trackingProvider, child) {
              final profile = profileProvider.profile;
              final hasActiveWalk = trackingProvider.isTracking;

              return CustomScrollView(
                slivers: [
                  // App Bar
                  SliverAppBar(
                    expandedHeight: 120,
                    floating: false,
                    pinned: true,
                    backgroundColor: AppColors.primary,
                    flexibleSpace: FlexibleSpaceBar(
                      title: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Hello, ${profile?.name?.split(' ').first ?? 'there'}!',
                            style: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const Text(
                            'Ready for a walk?',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.normal,
                            ),
                          ),
                        ],
                      ),
                      centerTitle: false,
                      titlePadding: const EdgeInsets.only(left: 16, bottom: 16),
                    ),
                    actions: [
                      IconButton(
                        icon: const Icon(Icons.account_balance_wallet),
                        onPressed: () => context.push(RouteNames.wallet),
                      ),
                    ],
                  ),

                  // Content
                  SliverPadding(
                    padding: const EdgeInsets.all(20),
                    sliver: SliverList(
                      delegate: SliverChildListDelegate([
                        // Active Walk (if any)
                        if (hasActiveWalk) ...[
                          ActiveWalkCard(
                            session: trackingProvider.currentSession!,
                            distance: trackingProvider.totalDistance,
                            duration: trackingProvider.elapsedMinutes,
                            onViewTracking: () {
                              // Already on tracking screen
                            },
                          ),
                          const SizedBox(height: 20),
                        ],

                        // Quick Stats
                        QuickStatsWidget(
                          totalWalks: profile?.totalWalks ?? 0,
                          rating: profile?.rating ?? 0.0,
                          memberSince: profile?.createdAt,
                        ),
                        const SizedBox(height: 24),

                        // Request Walk Button
                        if (!hasActiveWalk)
                          SizedBox(
                            width: double.infinity,
                            child: ElevatedButton.icon(
                              onPressed: _startNewWalk,
                              icon: const Icon(Icons.directions_walk, size: 28),
                              label: const Text('Request a Walk'),
                              style: ElevatedButton.styleFrom(
                                padding: const EdgeInsets.symmetric(vertical: 20),
                                backgroundColor: AppColors.primary,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(16),
                                ),
                              ),
                            ),
                          ),
                        const SizedBox(height: 24),

                        // Recent Walks
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Recent Walks',
                              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                    fontWeight: FontWeight.bold,
                                  ),
                            ),
                            if (walkProvider.walkHistory.isNotEmpty)
                              TextButton(
                                onPressed: () {
                                  // Navigate to full history
                                },
                                child: const Text('View All'),
                              ),
                          ],
                        ),
                        const SizedBox(height: 12),

                        // Walk History List
                        if (walkProvider.isLoading)
                          const Center(
                            child: Padding(
                              padding: EdgeInsets.all(32),
                              child: CircularProgressIndicator(),
                            ),
                          )
                        else if (walkProvider.walkHistory.isEmpty)
                          Center(
                            child: Padding(
                              padding: const EdgeInsets.all(32),
                              child: Column(
                                children: [
                                  const Icon(
                                    Icons.directions_walk_outlined,
                                    size: 64,
                                    color: AppColors.textSecondary,
                                  ),
                                  const SizedBox(height: 16),
                                  Text(
                                    'No walks yet',
                                    style: Theme.of(context).textTheme.titleMedium,
                                  ),
                                  const SizedBox(height: 8),
                                  Text(
                                    'Request your first walk to get started!',
                                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                          color: AppColors.textSecondary,
                                        ),
                                    textAlign: TextAlign.center,
                                  ),
                                ],
                              ),
                            ),
                          )
                        else
                          ...walkProvider.walkHistory.take(5).map((walk) {
                            return WalkHistoryCard(
                              walkRequest: walk,
                              onTap: () {
                                // View walk details
                              },
                            );
                          }).toList(),
                      ]),
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
