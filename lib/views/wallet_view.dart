import 'package:flutter/material.dart';
import '../controllers/shnit_controller.dart';
import '../services/shnit_api_service.dart';

/// 4. Гаманець SNT (Wallet): transfer, approve, transferFrom, автовиплата в пул.
class WalletView extends StatelessWidget {
  final ShnitController controller;

  const WalletView({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    final state = controller.tokenState;
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Баланс: ${state.balance.toStringAsFixed(2)} ${state.symbol}',
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
                const SizedBox(height: 4),
                Text('Фіксована емісія: ${state.totalSupply.toStringAsFixed(0)} SNT'),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    ElevatedButton(
                      onPressed: () => controller.transferSnt('0xRecipient', 2.0),
                      child: const Text('Transfer 2 SNT'),
                    ),
                    OutlinedButton(
                      onPressed: () => controller.approveSnt('me', 'amm_router', 50.0),
                      child: const Text('Approve 50 SNT'),
                    ),
                    OutlinedButton(
                      onPressed: () => controller.withdrawToPool(
                        ShnitApiService.minWithdrawThreshold,
                      ),
                      child: const Text('Автовиплата в пул'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
        if (controller.lastStatusMessage != null) ...[
          const SizedBox(height: 12),
          Text(controller.lastStatusMessage!),
        ],
      ],
    );
  }
}
