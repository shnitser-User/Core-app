import 'package:flutter/foundation.dart';

import 'core_controller.dart';
import '../models/snt_token_model.dart';
import '../services/shnit_api_service.dart';

/// Головний контролер платформи SHNIT, інтегрований із CoreController та ShnitApiService.
class ShnitController extends ChangeNotifier {
  final CoreController coreController;
  final ShnitApiService apiService;

  int _currentTabIndex = 0;
  String? _lastStatusMessage;
  bool _isLoading = false;

  ShnitController._(this.coreController, this.apiService);

  factory ShnitController({
    CoreController? coreController,
    ShnitApiService? apiService,
  }) {
    final core = coreController ?? CoreController();
    final api = apiService ?? ShnitApiService(coreService: core.coreService);
    return ShnitController._(core, api);
  }

  int get currentTabIndex => _currentTabIndex;
  SntTokenModel get tokenState => coreController.tokenState;
  String? get lastStatusMessage => _lastStatusMessage;
  bool get isLoading => _isLoading;
  bool get isPhoneVerified => apiService.isPhoneVerified;
  double get burnedSnt => apiService.burnedSnt;
  double get poolReserveSnt => apiService.poolReserveSnt;

  void setTab(int index) {
    if (_currentTabIndex == index) return;
    _currentTabIndex = index;
    notifyListeners();
  }

  void addReward(double amount) {
    coreController.addReward(amount);
    _lastStatusMessage = 'Нараховано ${amount.toStringAsFixed(2)} SNT';
    notifyListeners();
  }

  Future<bool> transferSnt(String to, double amount) async {
    _isLoading = true;
    notifyListeners();
    final ok = await apiService.transfer(to: to, amount: amount);
    _isLoading = false;
    _lastStatusMessage = ok
        ? 'Переказ ${amount.toStringAsFixed(2)} SNT на $to виконано'
        : 'Не вдалося виконати переказ SNT';
    notifyListeners();
    return ok;
  }

  Future<bool> approveSnt(String owner, String spender, double amount) async {
    final ok = await apiService.approve(
      owner: owner,
      spender: spender,
      amount: amount,
    );
    _lastStatusMessage = ok
        ? 'Дозвіл approve на ${amount.toStringAsFixed(2)} SNT надано'
        : 'Помилка approve';
    notifyListeners();
    return ok;
  }

  Future<double> swapCreatorToken(String symbol, double amountInSnt) async {
    _isLoading = true;
    notifyListeners();
    final out = await apiService.swapCreatorToken(
      creatorSymbol: symbol,
      amountInSnt: amountInSnt,
    );
    _isLoading = false;
    _lastStatusMessage = out > 0
        ? 'Своп виконано: отримано ${out.toStringAsFixed(3)} $symbol'
        : 'Недостатньо SNT для свопу';
    notifyListeners();
    return out;
  }

  Future<bool> boostContent(String contentId, double budgetSnt) async {
    final ok = await apiService.boostContent(
      contentId: contentId,
      budgetSnt: budgetSnt,
    );
    _lastStatusMessage = ok
        ? 'Ad Boost запущено (${budgetSnt.toStringAsFixed(2)} SNT)'
        : 'Не вдалося запустити Ad Boost';
    notifyListeners();
    return ok;
  }

  Future<bool> verifyPhone(String phone, String code) async {
    final ok = await apiService.verifyPhone(phone: phone, code: code);
    _lastStatusMessage = ok
        ? 'Телефон верифіковано! Бонус +1.00 SNT'
        : 'Перевірте номер та код підтвердження';
    notifyListeners();
    return ok;
  }

  Future<bool> withdrawToPool(double amount) async {
    final ok = await apiService.withdrawToPool(amount: amount);
    _lastStatusMessage = ok
        ? 'Виплату ${amount.toStringAsFixed(2)} SNT у пул ініційовано'
        : 'Мінімальний поріг виводу: ${ShnitApiService.minWithdrawThreshold.toStringAsFixed(0)} SNT';
    notifyListeners();
    return ok;
  }
}
