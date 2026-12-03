import 'package:apex_one/core/theme/app_colors.dart';
import 'package:apex_one/models/card_model.dart';
import 'package:flutter/foundation.dart';

class CardsNotifier extends ValueNotifier<List<CardModel>> {
  CardsNotifier()
    : super(const [
        CardModel(
          id: 'card-pine-9512',
          holderName: 'ISAIAS EVARISTO',
          last4: '9512',
          balance: 0,
          expiry: '06/28',
          color: AppColors.cardPine,
          brand: CardBrand.visa,
        ),
        CardModel(
          id: 'card-copper-2363',
          holderName: 'ISAIAS EVARISTO',
          last4: '2363',
          balance: 0,
          expiry: '06/28',
          color: AppColors.cardCopper,
          brand: CardBrand.visa,
        ),
        CardModel(
          id: 'card-plum-7845',
          holderName: 'ISAIAS EVARISTO',
          last4: '7845',
          balance: 0,
          expiry: '06/28',
          color: AppColors.cardPlum,
          brand: CardBrand.visa,
        ),
        CardModel(
          id: 'card-accent-4821',
          holderName: 'ISAIAS EVARISTO',
          last4: '4821',
          balance: 8540.20,
          expiry: '06/28',
          color: AppColors.accent,
          brand: CardBrand.visa,
        ),
      ]);

  void addCard(CardModel card) {
    value = List<CardModel>.unmodifiable([...value, card]);
  }
}
