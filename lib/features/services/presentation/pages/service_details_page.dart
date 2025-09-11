import 'package:bilcosglow/features/services/domain/entities/spa_service.dart';
import 'package:flutter/material.dart';

class ServiceDetailsPage extends StatelessWidget {
  final SpaService service;

  const ServiceDetailsPage({super.key, required this.service});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(service.name ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Service image
            if (service.imageUrl != null)
              Image.asset(
                service.imageUrl!,
                fit: BoxFit.cover,
                width: double.infinity,
                height: 220,
              ),

            const SizedBox(height: 16),

            // Service name
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Text(
                service.name rm,
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            const SizedBox(height: 8),

            // Description
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Text(
                service.description ?? "No description available.",
                style: const TextStyle(fontSize: 16),
              ),
            ),

            const SizedBox(height: 16),

            // Duration & Price
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Duration: ${service.duration?.inMinutes ?? 0} mins",
                  ),
                  Text(
                    "Price: \$${service.price?.toStringAsFixed(2) ?? '0.00'}",
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),

            // Book button
            Center(
              child: ElevatedButton(
                onPressed: () {
                  // TODO: booking action
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Booking coming soon...')),
                  );
                },
                child: const Text("Book Now"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}