import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/date_utils.dart';

class TrackingInfoCard extends StatelessWidget {
  final double distance;
  final int duration;
  final double? speed;

  const TrackingInfoCard({
    Key? key,
    required this.distance,
    required this.duration,
    this.speed,
  }) : super(key: key);

  String _formatDistance() {
    if (distance < 1) {
      return '${(distance * 1000).toStringAsFixed(0)} m';
    }
    return '${distance.toStringAsFixed(2)} km';
  }

  String _formatDuration() {
    return AppDateUtils.formatDuration(duration);
  }

  String _formatSpeed() {
    if (speed == null) return '0.0 km/h';
    return '${speed!.toStringAsFixed(1)} km/h';
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            // Distance
            _InfoItem(
              icon: Icons.straighten,
              label: 'Distance',
              value: _formatDistance(),
            ),
            
            // Divider
            Container(
              height: 40,
              width: 1,
              color: AppColors.divider,
            ),
            
            // Duration
            _InfoItem(
              icon: Icons.timer_outlined,
              label: 'Duration',
              value: _formatDuration(),
            ),
            
            // Divider
            Container(
              height: 40,
              width: 1,
              color: AppColors.divider,
            ),
            
            // Speed
            _InfoItem(
              icon: Icons.speed,
              label: 'Speed',
              value: _formatSpeed(),
            ),
          ],
        ),
      ),
    );
  }
}

class _InfoItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _InfoItem({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, color: AppColors.primary, size: 24),
        const SizedBox(height: 4),
        Text(
          label,
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: AppColors.textSecondary,
              ),
        ),
        const SizedBox(height: 2),
        Text(
          value,
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
        ),
      ],
    );
  }
}
