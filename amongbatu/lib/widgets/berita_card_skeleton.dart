import 'package:flutter/material.dart';

class BeritaCardSkeleton extends StatelessWidget {
  const BeritaCardSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 180,
      decoration: BoxDecoration(
        color: Colors.grey[300],
        borderRadius: BorderRadius.circular(16),
      ),
      alignment: Alignment.center,
      child: const Text(
        'Loading berita...',
        style: TextStyle(color: Colors.black45),
      ),
    );
  }
}
