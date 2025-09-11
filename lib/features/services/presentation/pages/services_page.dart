import 'package:bilcosglow/features/services/presentation/widgets/service_grid.dart';
import 'package:bilcosglow/features/services/presentation/widgets/service_image.dart';
import 'package:flutter/material.dart';

class ServicesPage extends StatelessWidget {
  const ServicesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('BilcosGlow')),
      body: Stack(
        children: [
          //background logo
          Positioned.fill(
            child: Opacity(
              opacity: 0.07,
              child: Image.asset(
                'assets/images/logo/IMG_5600.png',
                fit: BoxFit.cover,
              ),
            ),
          ),
          ServiceGrid(services: serviceImage),
        ],
      ),
    );
  }
}
