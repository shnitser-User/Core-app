import 'package:flutter/foundation.dart';

import '../models/snt_token_model.dart';
import '../services/core_service.dart';

/// Контролер ядра CORE для керування станом токена SNT.
class CoreController extends ChangeNotifier {
  final CoreService coreService;

  CoreController({CoreService? coreService})
      : coreService = coreService ?? CoreService();

  SntTokenModel get tokenState => coreService.state;

  void addReward(double amount) {
    if (amount <= 0) return;
    coreService.credit(amount);
    notifyListeners();
  }
}
