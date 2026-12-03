import 'package:apex_one/core/theme/app_colors.dart';
import 'package:apex_one/core/widgets/apex_one_logo.dart';
import 'package:apex_one/models/card_model.dart';
import 'package:material_ui/material_ui.dart';

class VirtualCard extends StatelessWidget {
  const VirtualCard({
    required this.card,
    super.key,
    this.compact = false,
    this.onAddCard,
  });

  final CardModel card;
  final bool compact;
  final VoidCallback? onAddCard;

  @override
  Widget build(BuildContext context) {
    if (compact) {
      return _CompactCard(card: card);
    }

    return _CompleteCard(card: card, onAddCard: onAddCard);
  }
}

class _CompactCard extends StatelessWidget {
  const _CompactCard({required this.card});

  final CardModel card;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 72,
      padding: const EdgeInsets.fromLTRB(22, 15, 22, 28),
      decoration: BoxDecoration(
        color: card.color,
        borderRadius: BorderRadius.circular(26),
        boxShadow: const [
          BoxShadow(
            color: AppColors.shadow,
            blurRadius: 18,
            offset: Offset(0, 8),
          ),
        ],
      ),
      child: Row(
        children: [
          Text(
            _brandName(card.brand),
            style: const TextStyle(
              color: AppColors.white,
              fontSize: 14,
              fontWeight: FontWeight.w800,
              fontStyle: FontStyle.italic,
              letterSpacing: 0.8,
            ),
          ),
          const Spacer(),
          Text(
            '•••• ${card.last4}',
            style: const TextStyle(
              color: AppColors.white,
              fontSize: 12,
              fontWeight: FontWeight.w600,
              letterSpacing: 1.2,
            ),
          ),
        ],
      ),
    );
  }
}

class _CompleteCard extends StatelessWidget {
  const _CompleteCard({required this.card, required this.onAddCard});

  final CardModel card;
  final VoidCallback? onAddCard;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 220,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(28),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [AppColors.ink, card.color],
        ),
        boxShadow: const [
          BoxShadow(
            color: AppColors.shadow,
            blurRadius: 30,
            offset: Offset(0, 16),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const ApexOneLogo(
                mode: ApexOneLogoMode.symbol,
                symbolSize: 30,
                symbolColor: AppColors.white,
                accentColor: AppColors.gold,
              ),
              const SizedBox(width: 10),
              Text(
                _brandName(card.brand),
                style: const TextStyle(
                  color: AppColors.white,
                  fontSize: 15,
                  fontWeight: FontWeight.w800,
                  fontStyle: FontStyle.italic,
                  letterSpacing: 0.8,
                ),
              ),
              const Spacer(),
              Text(
                '•••• ${card.last4}',
                style: const TextStyle(
                  color: AppColors.white,
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 1.2,
                ),
              ),
            ],
          ),
          const Spacer(),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Saldo disponível',
                      style: TextStyle(
                        color: Color(0xFFD6ECE7),
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      _formatCurrency(card.balance),
                      style: const TextStyle(
                        color: AppColors.white,
                        fontSize: 28,
                        fontWeight: FontWeight.w800,
                        letterSpacing: -0.8,
                      ),
                    ),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  const Text(
                    'VALIDADE',
                    style: TextStyle(
                      color: Color(0xFFD6ECE7),
                      fontSize: 9,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 1,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    card.expiry,
                    style: const TextStyle(
                      color: AppColors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 18),
          Row(
            children: [
              Expanded(
                child: Text(
                  card.holderName,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: Color(0xFFD6ECE7),
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 1,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Semantics(
                button: true,
                label: 'Adicionar cartão',
                child: InkWell(
                  onTap: onAddCard,
                  borderRadius: BorderRadius.circular(30),
                  child: Ink(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 10,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.ink,
                      borderRadius: BorderRadius.circular(30),
                      border: Border.all(
                        color: AppColors.white.withValues(alpha: 0.18),
                      ),
                    ),
                    child: const Text(
                      '+ Adicionar',
                      style: TextStyle(
                        color: AppColors.white,
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

String _brandName(CardBrand brand) {
  return switch (brand) {
    CardBrand.visa => 'VISA',
    CardBrand.unknown => 'CARTÃO',
  };
}

String _formatCurrency(double value) {
  final parts = value.toStringAsFixed(2).split('.');
  final digits = parts.first;
  final buffer = StringBuffer();

  for (var index = 0; index < digits.length; index++) {
    final remainingDigits = digits.length - index;

    buffer.write(digits[index]);

    if (remainingDigits > 1 && remainingDigits % 3 == 1) {
      buffer.write('.');
    }
  }

  return 'R\$ ${buffer.toString()},${parts.last}';
}
