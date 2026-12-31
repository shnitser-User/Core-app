import '../models/snt_token_model.dart';

/// Сервіс ядра CORE для роботи з токеном SNT (фіксована емісія).
class CoreService {
  static const double fixedTotalSupply = 100000000.0;

  SntTokenModel _state = const SntTokenModel(
    totalSupply: fixedTotalSupply,
    balance: 0.0,
  );

  SntTokenModel get state => _state;

  void credit(double amount) {
    if (amount <= 0) return;
    _state = _state.copyWith(balance: _state.balance + amount);
  }
}
