import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:eyewear_shop/core/theme/app_colors.dart';
import 'package:eyewear_shop/core/theme/text_styles.dart';
import 'package:eyewear_shop/core/utils/validators.dart';
import 'package:eyewear_shop/core/widgets/custom_text_field.dart';
import 'package:eyewear_shop/core/widgets/primary_button.dart';
import 'package:eyewear_shop/core/widgets/secondary_button.dart';
import 'package:eyewear_shop/data/models/hive_models.dart';
import 'package:eyewear_shop/features/customer/shop/presentation/providers/cart_providers.dart';
import 'package:eyewear_shop/l10n/app_localizations.dart';
import '../providers/checkout_providers.dart';

class CheckoutScreen extends ConsumerStatefulWidget {
  const CheckoutScreen({super.key});

  @override
  ConsumerState<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends ConsumerState<CheckoutScreen> {
  final _addressFormKey = GlobalKey<FormState>();

  final _fullNameCtrl = TextEditingController();
  final _phoneCtrl = TextEditingController();
  final _address1Ctrl = TextEditingController();
  final _address2Ctrl = TextEditingController();
  final _cityCtrl = TextEditingController();
  final _provinceCtrl = TextEditingController();
  final _postalCtrl = TextEditingController();
  bool _saveAsDefault = false;

  @override
  void dispose() {
    _fullNameCtrl.dispose();
    _phoneCtrl.dispose();
    _address1Ctrl.dispose();
    _address2Ctrl.dispose();
    _cityCtrl.dispose();
    _provinceCtrl.dispose();
    _postalCtrl.dispose();
    super.dispose();
  }

  void _nextStep() {
    final current = ref.read(currentCheckoutStepProvider);
    if (current == 0) {
      if (!_addressFormKey.currentState!.validate()) return;
      ref.read(shippingAddressProvider.notifier).state = {
        'fullName': _fullNameCtrl.text,
        'phone': _phoneCtrl.text,
        'addressLine1': _address1Ctrl.text,
        'addressLine2': _address2Ctrl.text,
        'city': _cityCtrl.text,
        'province': _provinceCtrl.text,
        'postalCode': _postalCtrl.text,
      };
    }
    if (current < 2) {
      ref.read(currentCheckoutStepProvider.notifier).state++;
    }
  }

  void _prevStep() {
    final current = ref.read(currentCheckoutStepProvider);
    if (current > 0) {
      ref.read(currentCheckoutStepProvider.notifier).state--;
    }
  }

  void _placeOrder() async {
    final cartItems = ref.read(cartProvider);
    final address = ref.read(shippingAddressProvider);
    final payment = ref.read(selectedPaymentMethodProvider);
    final prescription = ref.read(prescriptionProvider);

    final params = {
      'items': cartItems,
      'address': address,
      'payment': payment,
      'prescription': prescription,
    };

    final result = await ref.read(placeOrderProvider(params).future);
    if (result && mounted) {
      ref.read(currentCheckoutStepProvider.notifier).state = 0;
      ref.read(cartProvider.notifier).clearCart();
      context.go('/order-confirmation/order_${DateTime.now().millisecondsSinceEpoch}');
    }
  }

  @override
  Widget build(BuildContext context) {
    final step = ref.watch(currentCheckoutStepProvider);
    final cartItems = ref.watch(cartProvider);
    final placingOrder = ref.watch(placeOrderProvider({
      'items': cartItems,
      'address': ref.read(shippingAddressProvider),
      'payment': ref.read(selectedPaymentMethodProvider),
      'prescription': ref.read(prescriptionProvider),
    }));

    return Scaffold(
      appBar: AppBar(
        title: Text(
          AppLocalizations.of(context)!.checkout,
          style: AppTextStyles.headlineMedium(context),
        ),
        centerTitle: true,
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_rounded, size: 20),
          onPressed: () {
            if (step > 0) {
              _prevStep();
            } else {
              Navigator.of(context).pop();
            }
          },
        ),
        actions: [
          if (step < 2)
            TextButton(
              onPressed: () => context.go('/cart'),
              child: Text(
                AppLocalizations.of(context)!.cancel,
                style: AppTextStyles.bodyMedium(context).copyWith(
                  color: AppColors.error,
                ),
              ),
            ),
        ],
      ),
      body: Column(
        children: [
          _StepIndicator(currentStep: step),
          Expanded(
            child: switch (step) {
              0 => _ShippingStep(
                  formKey: _addressFormKey,
                  fullNameCtrl: _fullNameCtrl,
                  phoneCtrl: _phoneCtrl,
                  address1Ctrl: _address1Ctrl,
                  address2Ctrl: _address2Ctrl,
                  cityCtrl: _cityCtrl,
                  provinceCtrl: _provinceCtrl,
                  postalCtrl: _postalCtrl,
                  saveAsDefault: _saveAsDefault,
                  onToggleDefault: (v) =>
                      setState(() => _saveAsDefault = v),
                ),
              1 => const _PaymentStep(),
              2 => _ReviewStep(
                  cartItems: cartItems,
                  onPlaceOrder: _placeOrder,
                  isPlacing: placingOrder.valueOrNull ?? false,
                ),
              _ => const SizedBox.shrink(),
            },
          ),
          if (step < 2)
            Padding(
              padding: const EdgeInsets.all(16),
              child: PrimaryButton(
                text: step == 0 ? AppLocalizations.of(context)!.next : AppLocalizations.of(context)!.placeOrder,
                onPressed: _nextStep,
                icon: Icons.arrow_forward_rounded,
              ),
            ),
        ],
      ),
    );
  }
}

class _StepIndicator extends StatelessWidget {
  const _StepIndicator({required this.currentStep});

  final int currentStep;

  @override
  Widget build(BuildContext context) {
    final steps = [
      AppLocalizations.of(context)!.shippingInfo,
      AppLocalizations.of(context)!.paymentInfo,
      AppLocalizations.of(context)!.orderSummary,
    ];
    final icons = [
      Icons.local_shipping_outlined,
      Icons.payment_outlined,
      Icons.receipt_long_outlined,
    ];

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      child: Row(
        children: List.generate(steps.length, (index) {
          final isActive = index <= currentStep;
          final isCurrent = index == currentStep;

          return Expanded(
            child: Row(
              children: [
                if (index > 0)
                  Expanded(
                    child: Container(
                      height: 2,
                      color: isActive
                          ? AppColors.primary
                          : Colors.grey.shade300,
                    ),
                  ),
                Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 300),
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: isActive
                            ? AppColors.primary
                            : Colors.grey.shade200,
                        shape: BoxShape.circle,
                        border: isCurrent
                            ? Border.all(color: AppColors.primary, width: 2)
                            : null,
                      ),
                      child: Icon(
                        icons[index],
                        size: 20,
                        color: isActive ? Colors.white : Colors.grey.shade500,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      steps[index],
                      style: AppTextStyles.labelSmall(context).copyWith(
                        color: isActive
                            ? AppColors.primary
                            : Colors.grey.shade500,
                        fontWeight: isCurrent ? FontWeight.w600 : FontWeight.normal,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
                if (index < steps.length - 1)
                  Expanded(
                    child: Container(
                      height: 2,
                      color:
                          index < currentStep ? AppColors.primary : Colors.grey.shade300,
                    ),
                  ),
              ],
            ),
          );
        }),
      ),
    );
  }
}

class _ShippingStep extends StatelessWidget {
  const _ShippingStep({
    required this.formKey,
    required this.fullNameCtrl,
    required this.phoneCtrl,
    required this.address1Ctrl,
    required this.address2Ctrl,
    required this.cityCtrl,
    required this.provinceCtrl,
    required this.postalCtrl,
    required this.saveAsDefault,
    required this.onToggleDefault,
  });

  final GlobalKey<FormState> formKey;
  final TextEditingController fullNameCtrl;
  final TextEditingController phoneCtrl;
  final TextEditingController address1Ctrl;
  final TextEditingController address2Ctrl;
  final TextEditingController cityCtrl;
  final TextEditingController provinceCtrl;
  final TextEditingController postalCtrl;
  final bool saveAsDefault;
  final ValueChanged<bool> onToggleDefault;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      children: [
        Text(
          AppLocalizations.of(context)!.shippingAddress,
          style: AppTextStyles.headlineSmall(context),
        ),
        const SizedBox(height: 16),
        Form(
          key: formKey,
          child: Column(
            children: [
              CustomTextField(
                label: AppLocalizations.of(context)!.addressLabel,
                hint: AppLocalizations.of(context)!.fullName,
                controller: fullNameCtrl,
                validator: Validators.name,
                textInputAction: TextInputAction.next,
              ),
              const SizedBox(height: 12),
              CustomTextField(
                label: AppLocalizations.of(context)!.phoneNumber,
                hint: AppLocalizations.of(context)!.phoneHint,
                controller: phoneCtrl,
                validator: Validators.phone,
                keyboardType: TextInputType.phone,
                textInputAction: TextInputAction.next,
              ),
              const SizedBox(height: 12),
              CustomTextField(
                label: AppLocalizations.of(context)!.addressLine1,
                hint: AppLocalizations.of(context)!.addressLine1,
                controller: address1Ctrl,
                validator: Validators.address,
                textInputAction: TextInputAction.next,
              ),
              const SizedBox(height: 12),
              CustomTextField(
                label: AppLocalizations.of(context)!.addressLine2,
                hint: AppLocalizations.of(context)!.addressLine2,
                controller: address2Ctrl,
                textInputAction: TextInputAction.next,
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: CustomTextField(
                      label: AppLocalizations.of(context)!.city,
                      hint: 'Lahore',
                      controller: cityCtrl,
                      validator: (v) => Validators.required(v, 'City'),
                      textInputAction: TextInputAction.next,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: CustomTextField(
                      label: AppLocalizations.of(context)!.province,
                      hint: 'Punjab',
                      controller: provinceCtrl,
                      validator: (v) => Validators.required(v, 'Province'),
                      textInputAction: TextInputAction.next,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              CustomTextField(
                label: AppLocalizations.of(context)!.postalCode,
                hint: '54660',
                controller: postalCtrl,
                validator: Validators.postalCode,
                keyboardType: TextInputType.number,
                textInputAction: TextInputAction.done,
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Checkbox(
              value: saveAsDefault,
              onChanged: (v) => onToggleDefault(v ?? false),
              activeColor: AppColors.primary,
            ),
            Expanded(
              child: Text(
                AppLocalizations.of(context)!.setDefaultAddress,
                style: AppTextStyles.bodyMedium(context),
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        const _SavedAddressesSection(),
      ],
    );
  }
}

class _SavedAddressesSection extends ConsumerWidget {
  const _SavedAddressesSection();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final addressesAsync = ref.watch(savedAddressesProvider);

    return addressesAsync.when(
      data: (addresses) {
        if (addresses.isEmpty) return const SizedBox.shrink();
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              AppLocalizations.of(context)!.selectAddress,
              style: AppTextStyles.titleMedium(context),
            ),
            const SizedBox(height: 8),
            ...addresses.map(
              (addr) => _SavedAddressTile(
                address: addr,
                onSelect: () {
                  ref.read(shippingAddressProvider.notifier).state = addr;
                },
              ),
            ),
          ],
        );
      },
      loading: () => const SizedBox.shrink(),
      error: (_, __) => const SizedBox.shrink(),
    );
  }
}

class _SavedAddressTile extends StatelessWidget {
  const _SavedAddressTile({
    required this.address,
    required this.onSelect,
  });

  final Map<String, String> address;
  final VoidCallback onSelect;

  @override
  Widget build(BuildContext context) {
    return RadioListTile<Map<String, String>>(
      value: address,
      groupValue: null,
      onChanged: (_) => onSelect(),
      activeColor: AppColors.primary,
      contentPadding: EdgeInsets.zero,
      title: Text(
        address['fullName'] ?? '',
        style: AppTextStyles.titleMedium(context),
      ),
      subtitle: Text(
        '${address['addressLine1']}, ${address['city']}, ${address['province']}',
        style: AppTextStyles.bodySmall(context),
      ),
      secondary: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        decoration: BoxDecoration(
          color: AppColors.primary.withOpacity(0.1),
          borderRadius: BorderRadius.circular(6),
        ),
        child: const Icon(Icons.home_outlined, size: 18, color: AppColors.primary),
      ),
    );
  }
}

class _PaymentStep extends ConsumerWidget {
  const _PaymentStep();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selected = ref.watch(selectedPaymentMethodProvider);

    final methods = [
      {
        'id': 'jazzcash',
        'name': AppLocalizations.of(context)!.jazzCash,
        'icon': Icons.phone_android_outlined,
        'description': 'You\'ll be redirected to complete payment',
      },
      {
        'id': 'easypaisa',
        'name': AppLocalizations.of(context)!.easyPaisa,
        'icon': Icons.phone_android_outlined,
        'description': 'You\'ll be redirected to complete payment',
      },
      {
        'id': 'sadapay',
        'name': AppLocalizations.of(context)!.sadapay,
        'icon': Icons.credit_card_outlined,
        'description': 'Scan QR code or use account details',
      },
      {
        'id': 'nayapay',
        'name': AppLocalizations.of(context)!.nayapay,
        'icon': Icons.credit_card_outlined,
        'description': 'Scan QR code or use account details',
      },
      {
        'id': 'cod',
        'name': AppLocalizations.of(context)!.cod,
        'icon': Icons.money_outlined,
        'description': 'Pay when you receive your order',
      },
      {
        'id': 'bank',
        'name': AppLocalizations.of(context)!.bankTransfer,
        'icon': Icons.account_balance_outlined,
        'description': 'Transfer to our bank account',
      },
    ];

    return ListView(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      children: [
        Text(
          AppLocalizations.of(context)!.paymentMethod,
          style: AppTextStyles.headlineSmall(context),
        ),
        const SizedBox(height: 16),
        ...methods.map(
          (method) => _PaymentMethodTile(
            id: method['id'] as String,
            name: method['name'] as String,
            icon: method['icon'] as IconData,
            description: method['description'] as String,
            isSelected: selected == method['id'],
            onChanged: (v) => ref
                .read(selectedPaymentMethodProvider.notifier)
                .state = v,
          ),
        ),
        const SizedBox(height: 16),
        if (selected == 'sadapay' || selected == 'nayapay')
          _QRPaymentInfo(method: selected),
        if (selected == 'bank') const _BankTransferInfo(),
      ],
    );
  }
}

class _PaymentMethodTile extends StatelessWidget {
  const _PaymentMethodTile({
    required this.id,
    required this.name,
    required this.icon,
    required this.description,
    required this.isSelected,
    required this.onChanged,
  });

  final String id;
  final String name;
  final IconData icon;
  final String description;
  final bool isSelected;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        color: isSelected
            ? AppColors.primary.withOpacity(0.06)
            : Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: isSelected ? AppColors.primary : Colors.grey.shade200,
          width: isSelected ? 1.5 : 1,
        ),
      ),
      child: RadioListTile<String>(
        value: id,
        groupValue: isSelected ? id : null,
        onChanged: (v) {
          if (v != null) onChanged(v);
        },
        activeColor: AppColors.primary,
        contentPadding: const EdgeInsets.symmetric(horizontal: 12),
        title: Row(
          children: [
            Icon(icon, size: 22, color: AppColors.primary),
            const SizedBox(width: 10),
            Text(name, style: AppTextStyles.titleMedium(context)),
          ],
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 4),
          child: Text(
            description,
            style: AppTextStyles.bodySmall(context).copyWith(
              color: Colors.grey.shade600,
            ),
          ),
        ),
      ),
    );
  }
}

class _QRPaymentInfo extends StatelessWidget {
  const _QRPaymentInfo({required this.method});

  final String method;

  @override
  Widget build(BuildContext context) {
    final name = method == 'sadapay' ? 'SadaPay' : 'NayaPay';

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        children: [
          Text(
            '$name Payment',
            style: AppTextStyles.titleLarge(context),
          ),
          const SizedBox(height: 16),
          Container(
            width: 160,
            height: 160,
            decoration: BoxDecoration(
              color: Colors.grey.shade100,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.qr_code_2_outlined,
                    size: 64,
                    color: Colors.grey.shade400,
                  ),
                  const SizedBox(height: 8),
                    Text(
                      'Coming Soon',
                      style: AppTextStyles.labelSmall(context).copyWith(
                      color: Colors.grey.shade500,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          _AccountDetailRow(
            label: 'Account Title',
            value: 'Eyewear Shop Pvt Ltd',
          ),
          const SizedBox(height: 8),
          _AccountDetailRow(
            label: 'Account Number',
            value: method == 'sadapay' ? '03001234567' : '03009876543',
          ),
        ],
      ),
    );
  }
}

class _BankTransferInfo extends StatelessWidget {
  const _BankTransferInfo();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Bank Transfer Details',
            style: AppTextStyles.titleLarge(context),
          ),
          const SizedBox(height: 16),
          _AccountDetailRow(label: 'Bank', value: 'HBL'),
          const SizedBox(height: 8),
          _AccountDetailRow(label: 'Account Title', value: 'Eyewear Shop Pvt Ltd'),
          const SizedBox(height: 8),
          _AccountDetailRow(label: 'Account No.', value: '01234567890123'),
          const SizedBox(height: 8),
          _AccountDetailRow(label: 'IBAN', value: 'PK36SCBL0000001234567890'),
          const SizedBox(height: 16),
          SecondaryButton(
            text: 'Upload Payment Proof',
            onPressed: () {},
            icon: Icons.upload_file_outlined,
            height: 48,
          ),
        ],
      ),
    );
  }
}

class _AccountDetailRow extends StatelessWidget {
  const _AccountDetailRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: AppTextStyles.bodySmall(context)),
        Text(value, style: AppTextStyles.titleMedium(context)),
      ],
    );
  }
}

class _ReviewStep extends ConsumerWidget {
  const _ReviewStep({
    required this.cartItems,
    required this.onPlaceOrder,
    required this.isPlacing,
  });

  final List<HiveCartItem> cartItems;
  final VoidCallback onPlaceOrder;
  final bool isPlacing;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final address = ref.watch(shippingAddressProvider);
    final payment = ref.watch(selectedPaymentMethodProvider);
    final prescription = ref.watch(prescriptionProvider);
    final itemsTotal = cartItems.fold<double>(0, (s, i) => s + i.totalPrice);

    return ListView(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      children: [
        Text(
          AppLocalizations.of(context)!.orderSummary,
          style: AppTextStyles.headlineSmall(context),
        ),
        const SizedBox(height: 16),

        _ReviewSection(
          title: AppLocalizations.of(context)!.orderItems,
          child: Column(
            children: cartItems.map(
              (item) => Padding(
                padding: const EdgeInsets.symmetric(vertical: 6),
                child: Row(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: Image.network(
                        item.productImage,
                        width: 48,
                        height: 48,
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) => Container(
                          width: 48,
                          height: 48,
                          color: Colors.grey.shade200,
                          child: const Icon(Icons.image_outlined, size: 20),
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            item.productName,
                            style: AppTextStyles.bodyMedium(context),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          if (item.selectedLensOptionName != null)
                            Text(
                              item.selectedLensOptionName!,
                              style: AppTextStyles.bodySmall(context).copyWith(
                                color: AppColors.primary,
                              ),
                            ),
                        ],
                      ),
                    ),
                    Text(
                      'x${item.quantity}',
                      style: AppTextStyles.bodySmall(context),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      'PKR ${item.totalPrice.toStringAsFixed(0)}',
                      style: AppTextStyles.titleMedium(context),
                    ),
                  ],
                ),
              ),
            ).toList(),
          ),
        ),
        const SizedBox(height: 12),

        if (prescription != null)
          _ReviewSection(
            title: AppLocalizations.of(context)!.prescriptionDetails,
            child: Text(
              prescription.type == 'uploaded'
                  ? 'Uploaded prescription'
                  : _prescriptionSummary(prescription),
              style: AppTextStyles.bodyMedium(context),
            ),
          ),

        _ReviewSection(
          title: AppLocalizations.of(context)!.shippingAddress,
          child: Text(
            address.isNotEmpty
                ? '${address['fullName']}\n${address['addressLine1']}\n${address['city']}, ${address['province']} ${address['postalCode']}'
                : AppLocalizations.of(context)!.addNewAddress,
            style: AppTextStyles.bodyMedium(context),
          ),
        ),
        const SizedBox(height: 12),

        _ReviewSection(
          title: AppLocalizations.of(context)!.paymentMethod,
          child: Text(
            _paymentMethodName(payment, context),
            style: AppTextStyles.bodyMedium(context),
          ),
        ),
        const SizedBox(height: 16),

        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.grey.shade50,
            borderRadius: BorderRadius.circular(14),
          ),
          child: Column(
            children: [
              _PriceLine(
                label: AppLocalizations.of(context)!.subtotal,
                value: 'PKR ${itemsTotal.toStringAsFixed(0)}',
              ),
              const SizedBox(height: 8),
              _PriceLine(
                label: AppLocalizations.of(context)!.shipping,
                value: AppLocalizations.of(context)!.freeShipping,
                valueColor: AppColors.success,
              ),
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 12),
                child: Divider(),
              ),
              _PriceLine(
                label: AppLocalizations.of(context)!.total,
                value: 'PKR ${itemsTotal.toStringAsFixed(0)}',
                isBold: true,
              ),
            ],
          ),
        ),
        const SizedBox(height: 24),

        PrimaryButton(
          text: AppLocalizations.of(context)!.confirmOrder,
          onPressed: isPlacing ? null : onPlaceOrder,
          isLoading: isPlacing,
          icon: Icons.check_circle_outline,
        ),
        const SizedBox(height: 24),
      ],
    );
  }

  String _prescriptionSummary(HivePrescription p) {
    final parts = <String>[];
    if (p.sphereRight != null) parts.add('R: SPH ${p.sphereRight}');
    if (p.sphereLeft != null) parts.add('L: SPH ${p.sphereLeft}');
    return parts.isEmpty ? 'Manual entry' : parts.join(', ');
  }

  String _paymentMethodName(String id, BuildContext context) {
    return switch (id) {
      'jazzcash' => AppLocalizations.of(context)!.jazzCash,
      'easypaisa' => AppLocalizations.of(context)!.easyPaisa,
      'sadapay' => AppLocalizations.of(context)!.sadapay,
      'nayapay' => AppLocalizations.of(context)!.nayapay,
      'cod' => AppLocalizations.of(context)!.cod,
      'bank' => AppLocalizations.of(context)!.bankTransfer,
      _ => id,
    };
  }
}

class _ReviewSection extends StatelessWidget {
  const _ReviewSection({required this.title, required this.child});

  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: AppTextStyles.titleMedium(context)),
          const SizedBox(height: 8),
          child,
        ],
      ),
    );
  }
}

class _PriceLine extends StatelessWidget {
  const _PriceLine({
    required this.label,
    required this.value,
    this.valueColor,
    this.isBold = false,
  });

  final String label;
  final String value;
  final Color? valueColor;
  final bool isBold;

  @override
  Widget build(BuildContext context) {
    final style = isBold
        ? AppTextStyles.titleLarge(context)
        : AppTextStyles.bodyMedium(context);

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: style),
        Text(
          value,
          style: style.copyWith(
            color: valueColor ?? Theme.of(context).colorScheme.onSurface,
          ),
        ),
      ],
    );
  }
}
