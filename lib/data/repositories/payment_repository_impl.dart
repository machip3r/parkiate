import '../../domain/repositories/payment_repository.dart';

class PaymentRepositoryImpl implements PaymentRepository {
  final List<Map<String, dynamic>> _methods = [
    {'id': 'pm-1', 'type': 'card', 'last4': '4242', 'brand': 'Visa'},
  ];

  @override
  Future<bool> payWithApplePay(String reservationId, double amount) async {
    await Future.delayed(const Duration(seconds: 1));
    return true;
  }

  @override
  Future<bool> payWithGooglePay(String reservationId, double amount) async {
    await Future.delayed(const Duration(seconds: 1));
    return true;
  }

  @override
  Future<bool> payWithCard(String reservationId, double amount, String paymentMethodId) async {
    await Future.delayed(const Duration(seconds: 1));
    return true;
  }

  @override
  Future<List<Map<String, dynamic>>> getPaymentMethods() async => _methods;

  @override
  Future<void> addPaymentMethod(Map<String, dynamic> method) async {
    _methods.add(method);
  }
}
