import 'dart:async';

import 'package:bilcosglow/core/theme/app_pallete.dart';
import 'package:flutter/material.dart';

class AnimatedServiceCard extends StatefulWidget {
  final String serviceName;
  final List<String> imagePaths;
  const AnimatedServiceCard({
    super.key,
    required this.serviceName,
    required this.imagePaths,
  });

  @override
  State<AnimatedServiceCard> createState() => _AnimatedServiceCardState();
}

class _AnimatedServiceCardState extends State<AnimatedServiceCard> {
  int _currentImageIndex = 0;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(Duration(seconds: 2), (timer) {
      setState(() {
        _currentImageIndex =
            (_currentImageIndex + 1) % widget.imagePaths.length;
      });
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      clipBehavior: Clip.hardEdge,
      shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(12)),
      child: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset(widget.imagePaths[_currentImageIndex],
          fit: BoxFit.cover,
          ),
          Container(
            color: AppPallete.backgroundColor.withOpacity(0.3),
            alignment: Alignment.bottomCenter,
            padding: const EdgeInsets.all(8),
            child: Text(widget.serviceName,style: const TextStyle(
              color: AppPallete.whiteColor,
              fontWeight: FontWeight.bold,
              fontSize: 16
            ),
            textAlign: TextAlign.center,
            ),
            
          )
        ],
      ),
    );
  }
}
