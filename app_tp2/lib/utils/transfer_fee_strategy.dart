abstract class TransferFeeStrategy {
  double calculateFee(double amount);
}

class StandardTransferFeeStrategy implements TransferFeeStrategy {
  @override
  double calculateFee(double amount) {
    return amount * 0.01; // 1% fee
  }
}

class PremiumTransferFeeStrategy implements TransferFeeStrategy {
  @override
  double calculateFee(double amount) {
    return 0.0; // No fee for premium
  }
}

class BusinessTransferFeeStrategy implements TransferFeeStrategy {
  @override
  double calculateFee(double amount) {
    return amount * 0.005; // 0.5% fee
  }
}