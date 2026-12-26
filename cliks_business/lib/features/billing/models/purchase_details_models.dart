import 'package:flutter/foundation.dart';

double? _parseNullableDouble(dynamic raw) {
  if (raw == null) return null;
  if (raw is num) {
    final v = raw.toDouble();
    return v.isFinite ? v : null;
  }
  if (raw is String) {
    final v = double.tryParse(raw.trim().replaceAll(',', ''));
    return (v != null && v.isFinite) ? v : null;
  }
  return null;
}

int? _parseNullableInt(dynamic raw) {
  if (raw == null) return null;
  if (raw is int) return raw;
  if (raw is num) return raw.isFinite ? raw.toInt() : null;
  if (raw is String) return int.tryParse(raw.trim().replaceAll(',', ''));
  return null;
}

@immutable
class PurchaseAccountOption {
  final String id;
  final String name;
  final double? balance;

  const PurchaseAccountOption({
    required this.id,
    required this.name,
    this.balance,
  });

  factory PurchaseAccountOption.fromJson(Map<String, dynamic> json) {
    final rawId = json['id'] ?? json['_id'] ?? json['account_id'];
    final id = rawId?.toString().trim() ?? '';
    if (id.isEmpty) {
      throw const FormatException('Account entry is missing an id.');
    }
    final rawName =
        json['name'] ?? json['account_name'] ?? json['title'] ?? 'Account $id';
    final name = rawName.toString().trim();
    return PurchaseAccountOption(
      id: id,
      name: name.isEmpty ? 'Account $id' : name,
      balance: _parseNullableDouble(json['balance']),
    );
  }
}

@immutable
class PurchaseRecord {
  final String id;
  final String merchant;
  final double amount;
  final DateTime date;
  final int pointsEarned;
  final String? accountId;
  final String status;
  final double? gstAmount;

  const PurchaseRecord({
    required this.id,
    required this.merchant,
    required this.amount,
    required this.date,
    required this.pointsEarned,
    this.accountId,
    this.status = 'PAID',
    this.gstAmount,
  });

  factory PurchaseRecord.fromJson(Map<String, dynamic> json) {
    final rawId = json['id'] ?? json['_id'] ?? json['invoice_id'];
    final id = rawId?.toString().trim() ?? '';
    if (id.isEmpty) {
      throw const FormatException('Purchase record is missing its id.');
    }

    final rawMerchant =
        json['merchant'] ?? json['merchant_name'] ?? json['store'] ?? '';
    final merchant = rawMerchant.toString().trim();
    if (merchant.isEmpty) {
      throw const FormatException('Purchase record is missing merchant.');
    }

    final amount = _parseNullableDouble(json['amount'] ?? json['grand_total']);
    if (amount == null) {
      throw const FormatException('Purchase record has an invalid amount.');
    }

    final rawDate = json['date'] ?? json['created_at'] ?? json['purchased_on'];
    final date = DateTime.tryParse(rawDate?.toString().trim() ?? '');
    if (date == null) {
      throw const FormatException('Purchase record has an invalid date.');
    }

    final points =
        _parseNullableInt(json['points_earned'] ?? json['pointsEarned']) ?? 0;
    final rawAccountId = json['account_id']?.toString().trim();
    final rawStatus = json['status']?.toString().trim();

    return PurchaseRecord(
      id: id,
      merchant: merchant,
      amount: amount,
      date: date,
      pointsEarned: points,
      accountId: (rawAccountId == null || rawAccountId.isEmpty)
          ? null
          : rawAccountId,
      status: (rawStatus == null || rawStatus.isEmpty) ? 'PAID' : rawStatus,
      gstAmount: _parseNullableDouble(json['gst'] ?? json['gst_tax']),
    );
  }
}

@immutable
class PurchaseInvoiceItem {
  final String name;
  final num quantity;
  final double price;
  final double total;

  const PurchaseInvoiceItem({
    required this.name,
    required this.quantity,
    required this.price,
    required this.total,
  });

  factory PurchaseInvoiceItem.fromJson(Map<String, dynamic> json) {
    final name = (json['name'] ?? json['title'] ?? 'Item').toString().trim();
    final quantity =
        _parseNullableDouble(json['quantity'] ?? json['qty']) ?? 1;
    final price = _parseNullableDouble(json['price'] ?? json['rate']) ?? 0;
    final total = _parseNullableDouble(json['total']) ?? (quantity * price);
    return PurchaseInvoiceItem(
      name: name.isEmpty ? 'Item' : name,
      quantity: quantity == quantity.roundToDouble()
          ? quantity.toInt()
          : quantity,
      price: price,
      total: total,
    );
  }
}

@immutable
class PurchaseInvoiceDetail {
  final String id;
  final List<PurchaseInvoiceItem> items;
  final double grandTotal;
  final String? merchant;
  final DateTime? date;
  final double? gstAmount;

  const PurchaseInvoiceDetail({
    required this.id,
    required this.items,
    required this.grandTotal,
    this.merchant,
    this.date,
    this.gstAmount,
  });

  factory PurchaseInvoiceDetail.fromJson(Map<String, dynamic> json) {
    final rawId = json['id'] ?? json['_id'] ?? json['invoice_id'];
    final id = rawId?.toString().trim() ?? '';
    if (id.isEmpty) {
      throw const FormatException('Invoice is missing its id.');
    }

    final rawItems = json['items'];
    if (rawItems is! List) {
      throw const FormatException('Invoice response is missing items list.');
    }
    final items = rawItems
        .whereType<Map>()
        .map(
          (m) => PurchaseInvoiceItem.fromJson(
            m is Map<String, dynamic> ? m : Map<String, dynamic>.from(m),
          ),
        )
        .toList(growable: false);

    final grandTotal = _parseNullableDouble(
      json['grand_total'] ?? json['amount'] ?? json['total'],
    );
    if (grandTotal == null) {
      throw const FormatException('Invoice is missing grand_total.');
    }

    return PurchaseInvoiceDetail(
      id: id,
      items: items,
      grandTotal: grandTotal,
      merchant: json['merchant']?.toString().trim(),
      date: DateTime.tryParse(json['date']?.toString().trim() ?? ''),
      gstAmount: _parseNullableDouble(json['gst'] ?? json['gst_tax']),
    );
  }
}

@immutable
class LoyaltyWalletSummary {
  final int totalPoints;
  final double valueInr;

  const LoyaltyWalletSummary({
    required this.totalPoints,
    required this.valueInr,
  });

  factory LoyaltyWalletSummary.fromJson(Map<String, dynamic> json) {
    final walletMap = json['wallet'] is Map
        ? Map<String, dynamic>.from(json['wallet'] as Map)
        : null;
    final pts = _parseNullableInt(
      json['total_points'] ??
          json['points_balance'] ??
          walletMap?['points_balance'],
    );
    final val = _parseNullableDouble(
          json['value_inr'] ?? walletMap?['value_inr'],
        ) ??
        0.0;
    if (pts == null) {
      throw const FormatException(
        'Loyalty wallet response is missing total_points.',
      );
    }
    return LoyaltyWalletSummary(totalPoints: pts, valueInr: val);
  }
}

@immutable
class LoyaltyStatsSummary {
  final int totalEarned;
  final int totalRedeemed;

  const LoyaltyStatsSummary({
    required this.totalEarned,
    required this.totalRedeemed,
  });

  factory LoyaltyStatsSummary.fromJson(Map<String, dynamic> json) {
    final earned = _parseNullableInt(
      json['total_earned'] ?? json['lifetime_earned'] ?? json['earned_points'],
    );
    final redeemed = _parseNullableInt(
      json['total_redeemed'] ?? json['redeemed_points'],
    );
    if (earned == null || redeemed == null) {
      throw const FormatException(
        'Loyalty stats response is missing total_earned or total_redeemed.',
      );
    }
    return LoyaltyStatsSummary(totalEarned: earned, totalRedeemed: redeemed);
  }
}

@immutable
class LoyaltyMerchant {
  final String id;
  final String name;
  final String? tier;
  final int? availablePoints;
  final int? earnedPoints;
  final int? redeemedPoints;
  final double? totalSpend;
  final double? cashbackValue;
  final String? customerHandle;

  const LoyaltyMerchant({
    required this.id,
    required this.name,
    this.tier,
    this.availablePoints,
    this.earnedPoints,
    this.redeemedPoints,
    this.totalSpend,
    this.cashbackValue,
    this.customerHandle,
  });

  factory LoyaltyMerchant.fromJson(Map<String, dynamic> json) {
    final rawId = json['id'] ?? json['_id'] ?? json['merchant_id'];
    final id = rawId?.toString().trim() ?? '';
    if (id.isEmpty) {
      throw const FormatException('Merchant record is missing its id.');
    }
    final name = (json['name'] ?? json['merchant_name'] ?? '').toString().trim();
    if (name.isEmpty) {
      throw const FormatException('Merchant record is missing its name.');
    }
    return LoyaltyMerchant(
      id: id,
      name: name,
      tier: json['tier']?.toString().trim(),
      availablePoints: _parseNullableInt(
        json['available_points'] ?? json['points'],
      ),
      earnedPoints: _parseNullableInt(json['earned_points']),
      redeemedPoints: _parseNullableInt(json['redeemed_points']),
      totalSpend: _parseNullableDouble(json['total_spend']),
      cashbackValue: _parseNullableDouble(json['cashback_value']),
      customerHandle: json['customer']?.toString().trim(),
    );
  }
}

@immutable
class B2cIntegration {
  final String id;
  final String name;
  final String status;
  final String? subtitle;

  const B2cIntegration({
    required this.id,
    required this.name,
    required this.status,
    this.subtitle,
  });

  factory B2cIntegration.fromJson(Map<String, dynamic> json) {
    final rawId = json['id'] ?? json['_id'];
    final id = rawId?.toString().trim() ?? '';
    if (id.isEmpty) {
      throw const FormatException('Integration record is missing its id.');
    }
    final name = (json['name'] ?? json['merchant_name'] ?? '').toString().trim();
    if (name.isEmpty) {
      throw const FormatException('Integration record is missing its name.');
    }
    final status = (json['status'] ?? 'pending').toString().trim();
    return B2cIntegration(
      id: id,
      name: name,
      status: status.isEmpty ? 'pending' : status,
      subtitle: json['subtitle']?.toString().trim(),
    );
  }
}
