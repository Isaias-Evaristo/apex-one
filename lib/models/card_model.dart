import 'package:material_ui/material_ui.dart';

enum CardBrand { visa, unknown }

class CardModel {
  const CardModel({
    required this.id,
    required this.holderName,
    required this.last4,
    required this.balance,
    required this.expiry,
    required this.color,
    required this.brand,
  });

  final String id;
  final String holderName;
  final String last4;
  final double balance;
  final String expiry;
  final Color color;
  final CardBrand brand;

  CardModel copyWith({
    String? id,
    String? holderName,
    String? last4,
    double? balance,
    String? expiry,
    Color? color,
    CardBrand? brand,
  }) {
    return CardModel(
      id: id ?? this.id,
      holderName: holderName ?? this.holderName,
      last4: last4 ?? this.last4,
      balance: balance ?? this.balance,
      expiry: expiry ?? this.expiry,
      color: color ?? this.color,
      brand: brand ?? this.brand,
    );
  }
}
