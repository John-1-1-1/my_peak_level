import 'package:flutter/material.dart';
import '../screens/paywall_screen.dart';

class PremiumModal extends StatelessWidget {
  final VoidCallback onPremiumPurchased;

  const PremiumModal({super.key, required this.onPremiumPurchased});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.lock_outline, size: 48, color: Colors.amber),
          const SizedBox(height: 16),
          const Text(
            'Контент заблокирован',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          const Text(
            'Этот уровень доступен только пользователям с Premium подпиской.',
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 24),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const PaywallScreen()),
                ).then((_) => onPremiumPurchased());
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.amber,
                foregroundColor: Colors.black,
              ),
              child: const Text('УЗНАТЬ ПОДРОБНЕЕ'),
            ),
          ),
        ],
      ),
    );
  }
}