import 'package:flutter/material.dart';
import '../controllers/shnit_controller.dart';
import 'feed_view.dart';
import 'streams_view.dart';
import 'amm_market_view.dart';
import 'wallet_view.dart';
import 'profile_view.dart';

/// Головна оболонка навігації SHNIT (5 екранів + BottomNavigationBar).
class ShnitNavigationShell extends StatelessWidget {
  final ShnitController controller;

  const ShnitNavigationShell({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: controller,
      builder: (context, _) {
        final state = controller.tokenState;
        final pages = [
          FeedView(controller: controller),
          StreamsView(controller: controller),
          AmmMarketView(controller: controller),
          WalletView(controller: controller),
          ProfileView(controller: controller),
        ];

        return Scaffold(
          appBar: AppBar(
            title: const Text('SHNIT'),
            actions: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Center(
                  child: Chip(
                    avatar: const Icon(Icons.token, size: 16),
                    label: Text(
                      '${state.balance.toStringAsFixed(2)} ${state.symbol}',
                    ),
                  ),
                ),
              ),
            ],
          ),
          body: IndexedStack(
            index: controller.currentTabIndex,
            children: pages,
          ),
          bottomNavigationBar: BottomNavigationBar(
            currentIndex: controller.currentTabIndex,
            onTap: controller.setTab,
            type: BottomNavigationBarType.fixed,
            items: const [
              BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Стрічка'),
              BottomNavigationBarItem(icon: Icon(Icons.live_tv), label: 'Ефіри'),
              BottomNavigationBarItem(icon: Icon(Icons.swap_horiz), label: 'Біржа'),
              BottomNavigationBarItem(icon: Icon(Icons.account_balance_wallet), label: 'Гаманець'),
              BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Профіль'),
            ],
          ),
        );
      },
    );
  }
}
