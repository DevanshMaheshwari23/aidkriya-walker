import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';

class StarRatingWidget extends StatefulWidget {
  final double initialRating;
  final Function(double) onRatingChanged;
  final double size;
  final bool isEditable;
  final Color? activeColor;
  final Color? inactiveColor;

  const StarRatingWidget({
    Key? key,
    this.initialRating = 0.0,
    required this.onRatingChanged,
    this.size = 40,
    this.isEditable = true,
    this.activeColor,
    this.inactiveColor,
  }) : super(key: key);

  @override
  State<StarRatingWidget> createState() => _StarRatingWidgetState();
}

class _StarRatingWidgetState extends State<StarRatingWidget> {
  late double _currentRating;

  @override
  void initState() {
    super.initState();
    _currentRating = widget.initialRating;
  }

  void _updateRating(double rating) {
    if (!widget.isEditable) return;
    
    setState(() {
      _currentRating = rating;
    });
    widget.onRatingChanged(rating);
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(5, (index) {
        final starValue = index + 1.0;
        return GestureDetector(
          onTap: widget.isEditable
              ? () => _updateRating(starValue)
              : null,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4),
            child: _buildStar(starValue),
          ),
        );
      }),
    );
  }

  Widget _buildStar(double starValue) {
    final activeColor = widget.activeColor ?? AppColors.warning;
    final inactiveColor = widget.inactiveColor ?? AppColors.divider;

    IconData icon;
    Color color;

    if (_currentRating >= starValue) {
      // Full star
      icon = Icons.star;
      color = activeColor;
    } else if (_currentRating >= starValue - 0.5) {
      // Half star
      icon = Icons.star_half;
      color = activeColor;
    } else {
      // Empty star
      icon = Icons.star_border;
      color = inactiveColor;
    }

    return Icon(
      icon,
      size: widget.size,
      color: color,
    );
  }
}
