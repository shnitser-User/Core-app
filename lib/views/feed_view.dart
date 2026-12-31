import 'package:flutter/material.dart';
import '../controllers/shnit_controller.dart';

/// 1. Головна стрічка (Feed): тренди, дуети, рекламний буст (Ad Boost).
class FeedView extends StatelessWidget {
  final ShnitController controller;

  const FeedView({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    final items = [
      ('trend_1', 'Тренд дня: Creator Tokens', 'Огляд нових пулів ліквідності'),
      ('duet_1', 'Дует #SHNIT', 'Спільний відеоролик авторів'),
    ];
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: items.length,
      itemBuilder: (context, index) {
        final (id, title, subtitle) = items[index];
        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          child: ListTile(
            title: Text(title),
            subtitle: Text(subtitle),
            trailing: ElevatedButton.icon(
              onPressed: () => controller.boostContent(id, 5.0),
              icon: const Icon(Icons.rocket_launch, size: 16),
              label: const Text('Ad Boost'),
            ),
          ),
        );
      },
    );
  }
}
