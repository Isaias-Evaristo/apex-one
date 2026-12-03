import 'package:apex_one/core/theme/app_colors.dart';
import 'package:apex_one/models/card_model.dart';
import 'package:apex_one/state/cards_notifier.dart';
import 'package:apex_one/features/home/presentation/widgets/virtual_card.dart';
import 'package:material_ui/material_ui.dart';

class CardStack extends StatelessWidget {
  const CardStack({required this.cardsNotifier, super.key, this.onAddCard});

  final CardsNotifier cardsNotifier;
  final VoidCallback? onAddCard;

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<List<CardModel>>(
      valueListenable: cardsNotifier,
      builder: (context, cards, child) {
        if (cards.isEmpty) {
          return const _EmptyCardState();
        }

        final visibleCards = cards.length > 4
            ? cards.sublist(cards.length - 4)
            : List<CardModel>.from(cards);

        const cardOffset = 18.0;
        final stackHeight = 220 + ((visibleCards.length - 1) * cardOffset);

        return AnimatedSize(
          duration: const Duration(milliseconds: 350),
          curve: Curves.easeOutCubic,
          child: SizedBox(
            height: stackHeight,
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                for (var index = 0; index < visibleCards.length; index++)
                  Positioned(
                    top: index * cardOffset,
                    left: 0,
                    right: 0,
                    child: AnimatedSwitcher(
                      duration: const Duration(milliseconds: 350),
                      switchInCurve: Curves.easeOutBack,
                      switchOutCurve: Curves.easeIn,
                      child: VirtualCard(
                        key: ValueKey(visibleCards[index].id),
                        card: visibleCards[index],
                        compact: index != visibleCards.length - 1,
                        onAddCard: index == visibleCards.length - 1
                            ? onAddCard
                            : null,
                      ),
                    ),
                  ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _EmptyCardState extends StatelessWidget {
  const _EmptyCardState();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 36),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: AppColors.border),
      ),
      child: const Column(
        children: [
          Icon(
            Icons.credit_card_off_rounded,
            color: AppColors.textMuted,
            size: 38,
          ),
          SizedBox(height: 14),
          Text(
            'Nenhum cartão por aqui',
            style: TextStyle(
              color: AppColors.ink,
              fontSize: 16,
              fontWeight: FontWeight.w700,
            ),
          ),
          SizedBox(height: 6),
          Text(
            'Adicione um cartão para começar.',
            textAlign: TextAlign.center,
            style: TextStyle(color: AppColors.textSecondary, fontSize: 13),
          ),
        ],
      ),
    );
  }
}
