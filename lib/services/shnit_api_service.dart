import 'core_service.dart';
import '../models/snt_token_model.dart';

/// Сервіс інтеграції фронтенду SHNIT з бекендом CORE та смарт-контрактом SNTToken.sol.
class ShnitApiService {
  final CoreService coreService;
  final Map<String, double> _allowances = {};
  double poolReserveSnt = 1000000.0;
  double burnedSnt = 0.0;
  bool isPhoneVerified = false;

  static const double minWithdrawThreshold = 10.0;
  static const double welcomeBonusSnt = 1.0;

  ShnitApiService({CoreService? coreService})
      : coreService = coreService ?? CoreService();

  SntTokenModel get tokenState => coreService.state;

  /// Отримати allowance (SNTToken.sol: allowance[owner][spender]).
  Future<double> getAllowance(String owner, String spender) async {
    return _allowances['$owner:$spender'] ?? 0.0;
  }

  /// Переказ токенів (SNTToken.sol: transfer(address to, uint256 value)).
  Future<bool> transfer({required String to, required double amount}) async {
    if (to.trim().isEmpty || amount <= 0) return false;
    if (coreService.state.balance < amount) return false;
    // Локальне відображення транзакції; у продакшні заміна на web3dart RPC call.
    return true;
  }

  /// Дозвіл на списання (SNTToken.sol: approve(address spender, uint256 value)).
  Future<bool> approve({
    required String owner,
    required String spender,
    required double amount,
  }) async {
    if (spender.trim().isEmpty || amount < 0) return false;
    _allowances['$owner:$spender'] = amount;
    return true;
  }

  /// Переказ від імені власника (SNTToken.sol: transferFrom(from, to, value)).
  Future<bool> transferFrom({
    required String from,
    required String to,
    required String spender,
    required double amount,
  }) async {
    if (to.trim().isEmpty || amount <= 0) return false;
    final allowed = await getAllowance(from, spender);
    if (allowed < amount) return false;
    _allowances['$from:$spender'] = allowed - amount;
    return true;
  }

  /// Своп у AMM-пулі Creator Tokens.
  Future<double> swapCreatorToken({
    required String creatorSymbol,
    required double amountInSnt,
  }) async {
    if (amountInSnt <= 0 || coreService.state.balance < amountInSnt) return 0.0;
    final estimatedOut = amountInSnt * 0.997; // 0.3% комісія пулу
    return estimatedOut;
  }

  /// Запуск рекламного бусту (Ad Boost) із частковим Buyback & Burn.
  Future<bool> boostContent({
    required String contentId,
    required double budgetSnt,
  }) async {
    if (contentId.isEmpty || budgetSnt <= 0) return false;
    if (coreService.state.balance < budgetSnt) return false;
    burnedSnt += budgetSnt * 0.2; // 20% у Buyback & Burn
    poolReserveSnt += budgetSnt * 0.8;
    return true;
  }

  /// Антибот-верифікація телефону з нарахуванням вітального бонусу 1 SNT.
  Future<bool> verifyPhone({required String phone, required String code}) async {
    if (isPhoneVerified) return true;
    if (phone.trim().length < 10 || code.trim().length < 4) return false;
    isPhoneVerified = true;
    coreService.credit(welcomeBonusSnt);
    return true;
  }

  /// Автовиплата через пул із перевіркою мінімального порогу виводу.
  Future<bool> withdrawToPool({required double amount}) async {
    if (amount < minWithdrawThreshold) return false;
    if (coreService.state.balance < amount) return false;
    poolReserveSnt += amount;
    return true;
  }
}
