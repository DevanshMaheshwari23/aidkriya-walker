import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/services/storage_service.dart';
import '../../../../routes/route_names.dart';
import '../../../profile/presentation/providers/profile_provider.dart';
import '../../../matching/presentation/providers/matching_provider.dart';
import '../../../payment/presentation/providers/payment_provider.dart';
import '../widgets/quick_stats_widget.dart';
import '../widgets/incoming_request_card.dart';
import '../widgets/earnings_card.dart';

class WalkerHomeScreen extends StatefulWidget {
  const WalkerHomeScreen({Key? key}) : super(key: key);

  @override
  State<WalkerHomeScreen> createState() => _WalkerHomeScreenState();
}

class _WalkerHomeScreenState extends State<WalkerHomeScreen> {
  bool _isAvailable = true;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    final userId = StorageService.getUserId()!;
    final profileProvider = context.read<ProfileProvider>();
    final matchingProvider = context.read<MatchingProvider>();
    final paymentProvider = context.read<PaymentProvider>();
    
    await Future.wait([
      profileProvider.getProfile(userId),
      matchingProvider.fetchPendingRequests(userId),
      paymentProvider.fetchWalletBalance(userId),
    ]);
  }

  void _toggleAvailability() {
    setState(() {
      _isAvailable = !_isAvailable;
    });
    // TODO: Update availability on server
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: _loadData,
          child: Consumer3<ProfileProvider, MatchingProvider, PaymentProvider>(
            builder: (context, profileProvider, matchingProvider, paymentProvider, child) {
              final profile = profileProvider.profile;
              final pendingRequests = matchingProvider.pendingRequests;

              return CustomScrollView(
                slivers: [
                  // App Bar
                  SliverAppBar(
                    expandedHeight: 160,
                    floating: false,
                    pinned: true,
                    backgroundColor: AppColors.primary,
                    flexibleSpace: FlexibleSpaceBar(
                      title: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Hello, ${profile?.name?.split(' ').first ?? 'Walker'}!',
                            style: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Container(
                                width: 8,
                                height: 8,
                                decoration: BoxDecoration(
                                  color: _isAvailable ? AppColors.success : AppColors.error,
                                  shape: BoxShape.circle,
                                ),
                              ),
                              const SizedBox(width: 6),
                              Text(
                                _isAvailable ? 'Available' : 'Unavailable',
                                style: const TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.normal,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                      centerTitle: false,
                      titlePadding: const EdgeInsets.only(left: 16, bottom: 16),
                    ),
                    actions: [
                      Switch(
                        value: _isAvailable,
                        onChanged: (value) => _toggleAvailability(),
                        activeColor: AppColors.success,
                      ),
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
                        // Earnings Summary
                        EarningsCard(
                          walletBalance: paymentProvider.walletBalance,
                          todayEarnings: 0.0, // TODO: Calculate today's earnings
                          totalEarnings: profile?.totalWalks != null 
                              ? (profile!.totalWalks * 37.5) // Approximate
                              : 0.0,
                        ),
                        const SizedBox(height: 20),

                        // Quick Stats
                        QuickStatsWidget(
                          totalWalks: profile?.totalWalks ?? 0,
                          rating: profile?.rating ?? 0.0,
                          memberSince: profile?.createdAt,
                        ),
                        const SizedBox(height: 24),

                        // Pending Requests
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Walk Requests',
                              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                    fontWeight: FontWeight.bold,
                                  ),
                            ),
                            if (pendingRequests.isNotEmpty)
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 4,
                                ),
                                decoration: BoxDecoration(
                                  color: AppColors.error,
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Text(
                                  '${pendingRequests.length}',
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                          ],
                        ),
                        const SizedBox(height: 12),

                        // Pending Requests List
                        if (matchingProvider.isLoading)
                          const Center(
                            child: Padding(
                              padding: EdgeInsets.all(32),
                              child: CircularProgressIndicator(),
                            ),
                          )
                        else if (pendingRequests.isEmpty)
                          Center(
                            child: Padding(
                              padding: const EdgeInsets.all(32),
                              child: Column(
                                children: [
                                  Icon(
                                    _isAvailable 
                                        ? Icons.hourglass_empty 
                                        : Icons.notifications_off_outlined,
                                    size: 64,
                                    color: AppColors.textSecondary,
                                  ),
                                  const SizedBox(height: 16),
                                  Text(
                                    _isAvailable 
                                        ? 'No pending requests'
                                        : 'You are currently unavailable',
                                    style: Theme.of(context).textTheme.titleMedium,
                                  ),
                                  const SizedBox(height: 8),
                                  Text(
                                    _isAvailable
                                        ? 'New walk requests will appear here'
                                        : 'Turn on availability to receive requests',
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
                          ...pendingRequests.map((match) {
                            return IncomingRequestCard(
                              match: match,
                              onAccept: () async {
                                await matchingProvider.acceptWalkRequest(match.id);
                                // Navigate to tracking screen
                              },
                              onReject: () async {
                                await matchingProvider.rejectWalkRequest(match.id);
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
