import 'package:apex_one/core/theme/app_colors.dart';
import 'package:apex_one/models/card_model.dart';
import 'package:apex_one/utils/input_formatters.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

Future<CardModel?> showAddCardBottomSheet(BuildContext context) {
  return showModalBottomSheet<CardModel>(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    barrierColor: AppColors.ink.withValues(alpha: 0.55),
    builder: (context) {
      return const _AddCardBottomSheet();
    },
  );
}

class _AddCardBottomSheet extends StatefulWidget {
  const _AddCardBottomSheet();

  @override
  State<_AddCardBottomSheet> createState() => _AddCardBottomSheetState();
}

class _AddCardBottomSheetState extends State<_AddCardBottomSheet> {
  final TextEditingController _cardNumberController = TextEditingController();
  final TextEditingController _expiryController = TextEditingController();
  final TextEditingController _cvvController = TextEditingController();

  bool _submitting = false;
  bool _formValid = false;

  bool get _isVisa {
    final digits = _onlyDigits(_cardNumberController.text);
    return digits.startsWith('4');
  }

  @override
  void initState() {
    super.initState();

    _cardNumberController.addListener(_validateForm);
    _expiryController.addListener(_validateForm);
    _cvvController.addListener(_validateForm);
  }

  void _validateForm() {
    final cardNumber = _onlyDigits(_cardNumberController.text);
    final cvv = _onlyDigits(_cvvController.text);

    final valid =
        cardNumber.length == 16 &&
        _isValidExpiry(_expiryController.text) &&
        cvv.length == 3;

    if (_formValid == valid) {
      setState(() {});
      return;
    }

    setState(() {
      _formValid = valid;
    });
  }

  bool _isValidExpiry(String value) {
    final digits = _onlyDigits(value);

    if (digits.length != 4) {
      return false;
    }

    final month = int.tryParse(digits.substring(0, 2));
    final shortYear = int.tryParse(digits.substring(2, 4));

    if (month == null || shortYear == null || month < 1 || month > 12) {
      return false;
    }

    final year = 2000 + shortYear;
    final now = DateTime.now();

    return year > now.year || (year == now.year && month >= now.month);
  }

  Future<void> _submit() async {
    if (!_formValid || _submitting) {
      return;
    }

    final cardNumber = _onlyDigits(_cardNumberController.text);
    final expiry = _expiryController.text;
    final brand = cardNumber.startsWith('4')
        ? CardBrand.visa
        : CardBrand.unknown;

    setState(() {
      _submitting = true;
    });

    FocusScope.of(context).unfocus();

    await Future<void>.delayed(const Duration(milliseconds: 1500));

    if (!mounted) {
      return;
    }

    final card = CardModel(
      id: 'card-${DateTime.now().microsecondsSinceEpoch}',
      holderName: 'ISAIAS EVARISTO',
      last4: cardNumber.substring(cardNumber.length - 4),
      balance: 0,
      expiry: expiry,
      color: AppColors.accent,
      brand: brand,
    );

    Navigator.of(context).pop(card);
  }

  @override
  void dispose() {
    _cardNumberController
      ..removeListener(_validateForm)
      ..dispose();

    _expiryController
      ..removeListener(_validateForm)
      ..dispose();

    _cvvController
      ..removeListener(_validateForm)
      ..dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final keyboardHeight = MediaQuery.viewInsetsOf(context).bottom;

    return AnimatedPadding(
      duration: const Duration(milliseconds: 220),
      curve: Curves.easeOut,
      padding: EdgeInsets.only(bottom: keyboardHeight),
      child: Container(
        constraints: BoxConstraints(
          maxHeight: MediaQuery.sizeOf(context).height * 0.90,
        ),
        decoration: const BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
        ),
        child: SafeArea(
          top: false,
          child: AnimatedSwitcher(
            duration: const Duration(milliseconds: 300),
            child: _submitting
                ? const _LoadingContent(key: ValueKey('loading'))
                : SingleChildScrollView(
                    key: const ValueKey('form'),
                    padding: const EdgeInsets.fromLTRB(24, 16, 24, 24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const _SheetHandle(),
                        const SizedBox(height: 24),
                        const Text(
                          'Adicionar cartão',
                          style: TextStyle(
                            color: AppColors.ink,
                            fontSize: 26,
                            fontWeight: FontWeight.w800,
                            letterSpacing: -0.5,
                          ),
                        ),
                        const SizedBox(height: 6),
                        const Text(
                          'Informe os dados do seu cartão.',
                          style: TextStyle(
                            color: AppColors.textSecondary,
                            fontSize: 14,
                          ),
                        ),
                        const SizedBox(height: 28),
                        TextField(
                          controller: _cardNumberController,
                          keyboardType: TextInputType.number,
                          autofillHints: const [AutofillHints.creditCardNumber],
                          inputFormatters: const [CardNumberFormatter()],
                          decoration: InputDecoration(
                            labelText: 'Número do cartão',
                            hintText: '0000 0000 0000 0000',
                            suffixText: _isVisa ? 'VISA' : null,
                            suffixStyle: const TextStyle(
                              color: AppColors.ink,
                              fontWeight: FontWeight.w800,
                              fontStyle: FontStyle.italic,
                            ),
                          ),
                        ),
                        const SizedBox(height: 18),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: TextField(
                                controller: _expiryController,
                                keyboardType: TextInputType.number,
                                autofillHints: const [
                                  AutofillHints.creditCardExpirationDate,
                                ],
                                inputFormatters: const [ExpiryDateFormatter()],
                                decoration: const InputDecoration(
                                  labelText: 'Validade',
                                  hintText: 'MM/AA',
                                ),
                              ),
                            ),
                            const SizedBox(width: 14),
                            Expanded(
                              child: TextField(
                                controller: _cvvController,
                                keyboardType: TextInputType.number,
                                obscureText: true,
                                enableSuggestions: false,
                                autocorrect: false,
                                autofillHints: const [
                                  AutofillHints.creditCardSecurityCode,
                                ],
                                inputFormatters: [
                                  FilteringTextInputFormatter.digitsOnly,
                                  LengthLimitingTextInputFormatter(3),
                                ],
                                decoration: const InputDecoration(
                                  labelText: 'CVV',
                                  hintText: '000',
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 28),
                        _SubmitButton(enabled: _formValid, onPressed: _submit),
                      ],
                    ),
                  ),
          ),
        ),
      ),
    );
  }
}

class _SheetHandle extends StatelessWidget {
  const _SheetHandle();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        width: 42,
        height: 5,
        decoration: BoxDecoration(
          color: AppColors.border,
          borderRadius: BorderRadius.circular(20),
        ),
      ),
    );
  }
}

class _SubmitButton extends StatelessWidget {
  const _SubmitButton({required this.enabled, required this.onPressed});

  final bool enabled;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      enabled: enabled,
      label: 'Adicionar cartão',
      child: AnimatedContainer(
        width: double.infinity,
        height: 54,
        duration: const Duration(milliseconds: 220),
        decoration: BoxDecoration(
          color: enabled ? AppColors.ink : AppColors.border,
          borderRadius: BorderRadius.circular(18),
        ),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: enabled ? onPressed : null,
            borderRadius: BorderRadius.circular(18),
            child: Center(
              child: Text(
                'Adicionar cartão',
                style: TextStyle(
                  color: enabled ? AppColors.white : AppColors.textMuted,
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _LoadingContent extends StatelessWidget {
  const _LoadingContent({super.key});

  @override
  Widget build(BuildContext context) {
    return const SizedBox(
      height: 360,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          _PulsingDots(),
          SizedBox(height: 22),
          Text(
            'Adicionando seu cartão...',
            style: TextStyle(
              color: AppColors.ink,
              fontSize: 16,
              fontWeight: FontWeight.w700,
            ),
          ),
          SizedBox(height: 6),
          Text(
            'Estamos organizando tudo para você.',
            style: TextStyle(color: AppColors.textSecondary, fontSize: 13),
          ),
        ],
      ),
    );
  }
}

class _PulsingDots extends StatefulWidget {
  const _PulsingDots();

  @override
  State<_PulsingDots> createState() => _PulsingDotsState();
}

class _PulsingDotsState extends State<_PulsingDots>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 650),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _LoadingDot(
              scale: 0.75 + (_controller.value * 0.35),
              opacity: 0.45 + (_controller.value * 0.55),
            ),
            const SizedBox(width: 10),
            _LoadingDot(
              scale: 1.10 - (_controller.value * 0.35),
              opacity: 1 - (_controller.value * 0.55),
            ),
          ],
        );
      },
    );
  }
}

class _LoadingDot extends StatelessWidget {
  const _LoadingDot({required this.scale, required this.opacity});

  final double scale;
  final double opacity;

  @override
  Widget build(BuildContext context) {
    return Opacity(
      opacity: opacity,
      child: Transform.scale(
        scale: scale,
        child: Container(
          width: 15,
          height: 15,
          decoration: const BoxDecoration(
            color: AppColors.accent,
            shape: BoxShape.circle,
          ),
        ),
      ),
    );
  }
}

String _onlyDigits(String value) {
  return value.replaceAll(RegExp(r'\D'), '');
}
