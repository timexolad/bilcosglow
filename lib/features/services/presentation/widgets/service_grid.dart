import 'package:bilcosglow/features/services/domain/entities/spa_service.dart';
import 'package:bilcosglow/features/services/presentation/pages/service_details_page.dart';
import 'package:bilcosglow/features/services/presentation/widgets/animated_service_card.dart';
import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class ServiceGrid extends StatelessWidget {
  final Map<String, List<String>> services;
  const ServiceGrid({super.key, required this.services});

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 0.8,
        crossAxisSpacing: 8,
        mainAxisSpacing: 8,
      ),
      itemCount: services.length,
      itemBuilder: (context, index) {
        final serviceName = services.keys.elementAt(index);
        final images = services[serviceName] ?? [];

        return InkWell(
          onTap: () {
            final userId =
                Supabase.instance.client.auth.currentUser?.id ?? 'guest';

            final serviceEntity = SpaService(
              id: serviceName,
              name: serviceName,
              userId: userId,
              description: 'Details about $serviceName',
              price: 0.0, // optional, default
              category: serviceName,
              duration: const Duration(minutes: 60), // default duration
              imageUrl: images.isNotEmpty ? images.first : null,
            );

            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => ServiceDetailsPage(service: serviceEntity),
              ),
            );
          },
          child: AnimatedServiceCard(
            serviceName: serviceName,
            imagePaths: images,
          ),
        );
      },
    );
  }
}