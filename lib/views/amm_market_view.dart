import 'package:flutter/material.dart';
import '../controllers/shnit_controller.dart';

/// 3. Біржа творців (AMM Market): Creator Tokens, пули, своп, Buyback & Burn.
class AmmMarketView extends StatelessWidget {
  final ShnitController controller;

  const AmmMarketView({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Card(
          child: ListTile(
            leading: const Icon(Icons.local_fire_department),
            title: const Text('Buyback & Burn / Reward'),
            subtitle: Text(
              'Спалено: ${controller.burnedSnt.toStringAsFixed(2)} SNT | Пул: ${controller.poolReserveSnt.toStringAsFixed(0)} SNT',
            ),
          ),
        ),
        const SizedBox(height: 12),
        Card(
          child: ListTile(
            title: const Text('Пул: SNT / CRT-ALPHA'),
            subtitle: const Text('Комісія AMM: 0.3%'),
            trailing: ElevatedButton(
              onPressed: () => controller.swapCreatorToken('CRT-ALPHA', 5.0),
              child: const Text('Своп 5 SNT'),
            ),
          ),
        ),
      ],
    );
  }
}
