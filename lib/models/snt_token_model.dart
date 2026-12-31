/// Модель балансу та метаданих токена SNT (проєкт CORE).
class SntTokenModel {
  final String symbol;
  final double totalSupply;
  final double balance;

  const SntTokenModel({
    this.symbol = 'SNT',
    required this.totalSupply,
    required this.balance,
  });

  SntTokenModel copyWith({double? balance}) => SntTokenModel(
        symbol: symbol,
        totalSupply: totalSupply,
        balance: balance ?? this.balance,
      );
}
