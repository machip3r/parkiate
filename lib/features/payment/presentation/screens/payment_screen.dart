import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/router/app_router.dart';
import '../../../../core/providers/providers.dart';

class PaymentScreen extends ConsumerStatefulWidget {
  const PaymentScreen({
    super.key,
    required this.reservationId,
    required this.amount,
  });

  final String reservationId;
  final double amount;

  @override
  ConsumerState<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends ConsumerState<PaymentScreen> {
  int _selectedIndex = 0;
  bool _processing = false;

  Future<void> _pay() async {
    setState(() => _processing = true);
    final repo = ref.read(paymentRepositoryProvider);
    bool success = false;
    switch (_selectedIndex) {
      case 0:
        success = await repo.payWithApplePay(widget.reservationId, widget.amount);
        break;
      case 1:
        success = await repo.payWithGooglePay(widget.reservationId, widget.amount);
        break;
      case 2:
        success = await repo.payWithCard(widget.reservationId, widget.amount, 'pm-1');
        break;
    }
    setState(() => _processing = false);
    if (!mounted) return;
    if (success) {
      context.go(AppRouter.reservationSuccess, extra: {'reservationId': widget.reservationId});
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Payment')),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                '€${widget.amount.toStringAsFixed(2)}',
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(color: AppColors.primary),
              ),
              const SizedBox(height: 24),
              _PaymentOption(
                title: 'Apple Pay',
                icon: Icons.apple,
                selected: _selectedIndex == 0,
                onTap: () => setState(() => _selectedIndex = 0),
              ),
              const SizedBox(height: 12),
              _PaymentOption(
                title: 'Google Pay',
                icon: Icons.g_mobiledata,
                selected: _selectedIndex == 1,
                onTap: () => setState(() => _selectedIndex = 1),
              ),
              const SizedBox(height: 12),
              _PaymentOption(
                title: 'Credit Card •••• 4242',
                icon: Icons.credit_card,
                selected: _selectedIndex == 2,
                onTap: () => setState(() => _selectedIndex = 2),
              ),
              const Spacer(),
              ElevatedButton(
                onPressed: _processing ? null : _pay,
                child: _processing ? const SizedBox(height: 24, width: 24, child: CircularProgressIndicator(strokeWidth: 2)) : const Text('Pay'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _PaymentOption extends StatelessWidget {
  const _PaymentOption({
    required this.title,
    required this.icon,
    required this.selected,
    required this.onTap,
  });

  final String title;
  final IconData icon;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          border: Border.all(color: selected ? AppColors.primary : AppColors.outline),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            Icon(icon, size: 28),
            const SizedBox(width: 16),
            Expanded(child: Text(title, style: Theme.of(context).textTheme.titleSmall)),
            if (selected) Icon(Icons.check_circle, color: AppColors.primary),
          ],
        ),
      ),
    );
  }
}
