abstract class PaymentRepository {
  Future<bool> payWithApplePay(String reservationId, double amount);
  Future<bool> payWithGooglePay(String reservationId, double amount);
  Future<bool> payWithCard(String reservationId, double amount, String paymentMethodId);
  Future<List<Map<String, dynamic>>> getPaymentMethods();
  Future<void> addPaymentMethod(Map<String, dynamic> method);
}
