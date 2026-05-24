import 'package:flutter/material.dart';

class OnlineUserAvatar extends StatelessWidget {
  final String avatarUrl;
  final String name;
  final bool isOnline;
  final double radius;

  const OnlineUserAvatar({
    super.key,
    required this.avatarUrl,
    required this.name,
    this.isOnline = false,
    this.radius = 28,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Stack(
          children: [
            CircleAvatar(
              radius: radius,
              backgroundImage: NetworkImage(avatarUrl),
              backgroundColor: Theme.of(context).colorScheme.surfaceContainerHighest,
            ),
            if (isOnline)
              Positioned(
                right: 0,
                bottom: 0,
                child: Container(
                  width: 16,
                  height: 16,
                  decoration: BoxDecoration(
                    color: Colors.green,
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: Theme.of(context).scaffoldBackgroundColor,
                      width: 3,
                    ),
                  ),
                ),
              ),
          ],
        ),
        const SizedBox(height: 6),
        SizedBox(
          width: radius * 2.5,
          child: Text(
            name,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 12),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }
}
