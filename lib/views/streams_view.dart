import 'package:flutter/material.dart';
import '../controllers/shnit_controller.dart';

/// 2. Прямі ефіри (Streams): донати виключно в токенах SNT (без подарунків).
class StreamsView extends StatelessWidget {
  final ShnitController controller;

  const StreamsView({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'LIVE: Запуск токенів творця',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                const Text('Підтримка авторів виключно у токенах SNT.'),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 8,
                  children: [
                    ElevatedButton(
                      onPressed: () => controller.transferSnt('creator_stream_1', 1.0),
                      child: const Text('Донат 1 SNT'),
                    ),
                    OutlinedButton(
                      onPressed: () => controller.addReward(0.5),
                      child: const Text('Бонус за репост +0.5 SNT'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
