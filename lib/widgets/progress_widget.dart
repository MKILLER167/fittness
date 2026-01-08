import 'package:flutter/material.dart';

class ProgressWidget extends StatelessWidget {
  final String title;
  final double progress;
  final Color? color;
  final double? height;
  final double? width;

  const ProgressWidget({
    super.key,
    required this.title,
    required this.progress,
    this.color,
    this.height = 8.0,
    this.width,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: Theme.of(context).textTheme.titleMedium,
        ),
        const SizedBox(height: 8),
        Container(
          height: height,
          width: width ?? double.infinity,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(4),
            color: (color ?? Theme.of(context).primaryColor).withOpacity(0.1),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: progress.clamp(0.0, 1.0),
              backgroundColor: Colors.grey[300],
              valueColor: AlwaysStoppedAnimation<Color>(color ?? Theme.of(context).primaryColor),
              minHeight: height ?? 8.0,
            ),
          ),
        ),
      ],
    );
  }
}
