import 'package:flutter/foundation.dart';

/// Supported payment modes for Transaction payment submission.
class SupportedPaymentModes {
  SupportedPaymentModes._();

  static const List<String> receiveModes = <String>[
    'UPI',
    'Bank Transfer',
    'Cash',
    'Cheque',
  ];

  static const List<String> supplierModes = <String>[
    'Bank Transfer',
    'UPI',
    'Cash',
    'Cheque',
  ];

  static bool isValidReceiveMode(String mode) => receiveModes.contains(mode);

  static bool isValidSupplierMode(String mode) => supplierModes.contains(mode);
}

/// Exact integer-minor-unit (paise) monetary helper to avoid floating-point
/// rounding errors when parsing, validating, and formatting currency values.
class MoneyAmount {
  MoneyAmount._();

  /// Maximum allowed amount in paise (₹9,99,99,99,99,999.99).
  static const int maxAllowedPaise = 99999999999999;

  /// Parses a user-entered decimal string (up to 2 decimal places) into paise.
  /// Returns `null` if the string is empty or invalid.
  static int? tryParseInputToPaise(String raw) {
    final trimmed = raw.trim().replaceAll(',', '');
    if (trimmed.isEmpty) return null;
    final match = RegExp(r'^(\d+)(?:\.(\d{1,2}))?$').firstMatch(trimmed);
    if (match == null) return null;

    final wholeStr = match.group(1)!;
    final fracStr = (match.group(2) ?? '').padRight(2, '0');
    final whole = int.tryParse(wholeStr);
    final frac = int.tryParse(fracStr);
    if (whole == null || frac == null) return null;
    if (whole > 999999999999) return null;
    final paise = whole * 100 + frac;
    if (paise > maxAllowedPaise) return null;
    return paise;
  }

  /// Strictly parses a JSON monetary field (`num` or numeric `String`) into
  /// paise. Returns `null` only when [raw] is `null`. Throws [FormatException]
  /// when [raw] is malformed (e.g., non-numeric string, bool, map, list, NaN).
  static int? parseJsonNullablePaise(dynamic raw, {required String fieldName}) {
    if (raw == null) return null;
    if (raw is bool || raw is List || raw is Map) {
      throw FormatException('Malformed monetary field "$fieldName".');
    }
    if (raw is int) {
      return raw * 100;
    }
    if (raw is double) {
      if (raw.isNaN || raw.isInfinite) {
        throw FormatException('Non-finite monetary field "$fieldName".');
      }
      final parsed = tryParseInputToPaise(raw.toStringAsFixed(2));
      if (parsed == null && raw < 0) {
        final negParsed = tryParseInputToPaise(raw.abs().toStringAsFixed(2));
        if (negParsed != null) return -negParsed;
      }
      if (parsed != null) return parsed;
      throw FormatException('Out-of-range monetary field "$fieldName".');
    }
    if (raw is String) {
      final s = raw.trim();
      if (s.isEmpty) {
        throw FormatException('Empty string for monetary field "$fieldName".');
      }
      final isNegative = s.startsWith('-');
      final unsigned = isNegative ? s.substring(1) : s;
      final parsed = tryParseInputToPaise(unsigned);
      if (parsed == null) {
        throw FormatException('Malformed monetary field "$fieldName": "$raw".');
      }
      return isNegative ? -parsed : parsed;
    }
    throw FormatException('Unsupported type for monetary field "$fieldName".');
  }

  /// Converts paise into a JSON-serializable `num` (`int` when whole rupees,
  /// exact 2-decimal `double` when fractional paise exist).
  static num toJsonNumber(int paise) {
    if (paise % 100 == 0) {
      return paise ~/ 100;
    }
    final whole = paise ~/ 100;
    final frac = (paise.abs() % 100).toString().padLeft(2, '0');
    return double.parse('$whole.$frac');
  }

  /// Formats paise using Indian grouping (`₹ 50,000` or `₹ 50,000.50`).
  static String formatRupees(int paise, {bool withSpace = true}) {
    final prefix = withSpace ? '₹ ' : '₹';
    final isNegative = paise < 0;
    final absPaise = paise.abs();
    final whole = absPaise ~/ 100;
    final frac = absPaise % 100;

    final wholeStr = whole.toString();
    final String grouped;
    if (wholeStr.length <= 3) {
      grouped = wholeStr;
    } else {
      final last3 = wholeStr.substring(wholeStr.length - 3);
      final rest = wholeStr.substring(0, wholeStr.length - 3);
      final groupedRest = rest.replaceAllMapped(
        RegExp(r'(\d+?)(?=(\d{2})+$)'),
        (m) => '${m[1]},',
      );
      grouped = '$groupedRest,$last3';
    }

    final fracSuffix = frac == 0 ? '' : '.${frac.toString().padLeft(2, '0')}';
    return '${isNegative ? '-' : ''}$prefix$grouped$fracSuffix';
  }
}

/// Distinct identifier bundle for Transaction account/workspace scoping.
/// Keeps signed-in user identity, branch/showroom scope, and bank/cash
/// financial account ID strictly separate.
@immutable
class TransactionAccountContext {
  final bool isAccountSelected;
  final String userAccountKey;
  final String accountDisplayName;
  final String accountEmail;
  final String showroomScope;
  final int? selectedFinancialAccountId;

  const TransactionAccountContext({
    required this.isAccountSelected,
    required this.userAccountKey,
    required this.accountDisplayName,
    required this.accountEmail,
    required this.showroomScope,
    this.selectedFinancialAccountId,
  });

  const TransactionAccountContext.unselected({
    this.showroomScope = 'All Showrooms',
  }) : isAccountSelected = false,
       userAccountKey = '',
       accountDisplayName = '',
       accountEmail = '',
       selectedFinancialAccountId = null;

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is TransactionAccountContext &&
        other.isAccountSelected == isAccountSelected &&
        other.userAccountKey == userAccountKey &&
        other.accountDisplayName == accountDisplayName &&
        other.accountEmail == accountEmail &&
        other.showroomScope == showroomScope &&
        other.selectedFinancialAccountId == selectedFinancialAccountId;
  }

  @override
  int get hashCode => Object.hash(
    isAccountSelected,
    userAccountKey,
    accountDisplayName,
    accountEmail,
    showroomScope,
    selectedFinancialAccountId,
  );
}

/// A record returned by the general transactions ledger.
class RecordedPayment {
  const RecordedPayment({
    required this.id,
    required this.isIncome,
    required this.description,
    required this.amountPaise,
    this.category,
    this.paymentMode,
    this.date,
    this.notes,
    this.status,
  });

  final String id;
  final bool isIncome;
  final String description;
  final int? amountPaise;
  final String? category;
  final String? paymentMode;
  final DateTime? date;
  final String? notes;
  final String? status;

  static RecordedPayment? fromJson(Map<String, dynamic> json) {
    final type =
        (json['type'] ?? json['transaction_type'] ?? json['transactionType'])
            ?.toString()
            .toLowerCase();
    final isIncome = switch (type) {
      'income' || 'credit' => true,
      'expense' || 'debit' => false,
      _ => null,
    };
    if (isIncome == null) return null;
    final id = json['id']?.toString().trim();
    if (id == null || id.isEmpty) {
      throw const FormatException('A payment transaction is missing its ID.');
    }
    return RecordedPayment(
      id: id,
      isIncome: isIncome,
      description: (json['description'] ?? json['title'] ?? json['name'] ?? '')
          .toString()
          .trim(),
      amountPaise: MoneyAmount.parseJsonNullablePaise(
        json['amount'],
        fieldName: 'amount',
      ),
      category: json['category']?.toString(),
      paymentMode: _extractPaymentMode(json),
      date: DateTime.tryParse(
        (json['date'] ?? json['created_at'] ?? '').toString(),
      ),
      notes: json['notes']?.toString(),
      status: json['status']?.toString(),
    );
  }
}

/// Response model for `GET /payments/reports`.
/// Distinguishes missing/null fields from confirmed zero values.
@immutable
class PaymentReportSummary {
  final int? totalInflowPaise;
  final int? totalOutflowPaise;
  final int? availableBalancePaise;
  final int? netCashBalancePaise;
  final List<PaymentLedgerRecord>? receivables;
  final List<PaymentLedgerRecord>? payables;
  final List<BankCashRegisterRecord>? accounts;
  final String? accountsError;
  final List<PaymentLedgerRecord>? overdueInvoices;

  const PaymentReportSummary({
    required this.totalInflowPaise,
    required this.totalOutflowPaise,
    this.availableBalancePaise,
    this.netCashBalancePaise,
    this.receivables,
    this.payables,
    this.accounts,
    this.accountsError,
    this.overdueInvoices,
  });

  factory PaymentReportSummary.fromResponseMap(
    Map<String, dynamic> response, {
    String accountKey = '',
  }) {
    final rawData = response['data'];
    if (rawData == null) {
      throw const FormatException(
        'Payment reports response is missing the "data" object.',
      );
    }
    if (rawData is! Map) {
      throw const FormatException(
        'Payment reports "data" field is not a JSON object.',
      );
    }
    final data = rawData is Map<String, dynamic>
        ? rawData
        : Map<String, dynamic>.from(rawData);

    final receivables = _reportRows(
      data['receivables'],
      (row) => PaymentLedgerRecord.fromReport(row, accountKey: accountKey),
    );
    final payables = _reportRows(
      data['payables'],
      (row) => PaymentLedgerRecord.fromReport(row, accountKey: accountKey),
    );
    List<BankCashRegisterRecord>? accounts;
    String? accountsError;
    try {
      accounts = _reportRows(
        data['accounts'],
        (row) => BankCashRegisterRecord.fromReport(row, accountKey: accountKey),
      );
    } on FormatException catch (error) {
      accountsError = error.message;
    }

    return PaymentReportSummary(
      totalInflowPaise:
          _reportMoney(data['total_inflow'], 'total_inflow') ??
          _sumReportAmounts(receivables?.map((row) => row.paidAmountPaise)),
      totalOutflowPaise:
          _reportMoney(data['total_outflow'], 'total_outflow') ??
          _sumReportAmounts(payables?.map((row) => row.paidAmountPaise)),
      availableBalancePaise:
          _reportMoney(data['available_balance'], 'available_balance') ??
          _sumReportAmounts(accounts?.map((row) => row.currentBalancePaise)),
      netCashBalancePaise: _reportMoney(
        data['net_cash_balance'],
        'net_cash_balance',
      ),
      receivables: receivables,
      payables: payables,
      accounts: accounts,
      accountsError: accountsError,
      overdueInvoices: _reportRows(
        data['overdueInvoices'],
        (row) => PaymentLedgerRecord.fromReport(
          row,
          accountKey: accountKey,
          overdue: true,
        ),
      ),
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is PaymentReportSummary &&
        other.totalInflowPaise == totalInflowPaise &&
        other.totalOutflowPaise == totalOutflowPaise &&
        other.availableBalancePaise == availableBalancePaise &&
        other.netCashBalancePaise == netCashBalancePaise &&
        listEquals(other.receivables, receivables) &&
        listEquals(other.payables, payables) &&
        listEquals(other.accounts, accounts) &&
        other.accountsError == accountsError &&
        listEquals(other.overdueInvoices, overdueInvoices);
  }

  @override
  int get hashCode => Object.hash(
    totalInflowPaise,
    totalOutflowPaise,
    availableBalancePaise,
    netCashBalancePaise,
    Object.hashAll(receivables ?? const []),
    Object.hashAll(payables ?? const []),
    Object.hashAll(accounts ?? const []),
    accountsError,
    Object.hashAll(overdueInvoices ?? const []),
  );
}

int? _reportMoney(Object? value, String field) =>
    MoneyAmount.parseJsonNullablePaise(value, fieldName: field);

int? _sumReportAmounts(Iterable<int?>? values) {
  if (values == null) return null;
  var total = 0;
  for (final value in values) {
    if (value == null) return null;
    total += value;
  }
  return total;
}

List<T>? _reportRows<T>(Object? value, T Function(Map<String, dynamic>) parse) {
  if (value == null) return null;
  if (value is! List || value.any((item) => item is! Map<String, dynamic>)) {
    throw const FormatException('Invalid list in payment report.');
  }
  return List<T>.unmodifiable(value.cast<Map<String, dynamic>>().map(parse));
}

/// Verified customer or supplier option returned by a real backend lookup.
@immutable
class PaymentPartyOption {
  final int id;
  final String name;
  final String? secondaryLabel;
  final String accountKey;

  const PaymentPartyOption({
    required this.id,
    required this.name,
    this.secondaryLabel,
    required this.accountKey,
  });

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is PaymentPartyOption &&
        other.id == id &&
        other.name == name &&
        other.secondaryLabel == secondaryLabel &&
        other.accountKey == accountKey;
  }

  @override
  int get hashCode => Object.hash(id, name, secondaryLabel, accountKey);
}

/// Verified transaction table row model for receivables/payables when a
/// backend listing contract is available.
@immutable
class PaymentLedgerRecord {
  final String id;
  final String? date;
  final String? partyName;
  final String? invoiceLinked;
  final int? totalOriginalPaise;
  final int? paidAmountPaise;
  final String? mode;
  final String? reconciliationStatus;
  final String accountKey;

  const PaymentLedgerRecord({
    required this.id,
    this.date,
    this.partyName,
    this.invoiceLinked,
    this.totalOriginalPaise,
    this.paidAmountPaise,
    this.mode,
    this.reconciliationStatus,
    required this.accountKey,
  });

  factory PaymentLedgerRecord.fromReport(
    Map<String, dynamic> row, {
    required String accountKey,
    bool overdue = false,
  }) {
    final id =
        (row['payment_number'] ??
                row['payment_id'] ??
                row['id'] ??
                row['invoice_number'])
            ?.toString();
    if (id == null || id.isEmpty) {
      throw const FormatException('Missing payment record ID.');
    }
    return PaymentLedgerRecord(
      id: id,
      accountKey: accountKey,
      date:
          (overdue ? row['due_date'] : row['payment_date'] ?? row['created_at'])
              ?.toString()
              .split('T')
              .first,
      partyName:
          (row['party_name'] ??
                  row['customer_name'] ??
                  row['supplier_name'] ??
                  row['client_name'])
              ?.toString(),
      invoiceLinked:
          (row['invoice_number'] ?? row['invoice_id'] ?? row['purchase_id'])
              ?.toString(),
      totalOriginalPaise: _reportMoney(
        row['total_original_amount'] ??
            row['original_due_amount'] ??
            row['totalOriginalAmount'] ??
            row['total_original'] ??
            row['total_amount'],
        'total_amount',
      ),
      paidAmountPaise: _reportMoney(
        row['paid_amount'] ??
            row['paidAmount'] ??
            (overdue ? null : row['amount']),
        'paid_amount',
      ),
      mode: _extractPaymentMode(row),
      reconciliationStatus: row['reconciliation_status']?.toString(),
    );
  }
}

String? _extractPaymentMode(Map<String, dynamic> json) {
  for (final key in const [
    'payment_mode',
    'payment_method',
    'paymentMode',
    'paymentMethod',
    'mode',
    'method',
    'payment_type',
  ]) {
    final raw = json[key]?.toString().trim();
    if (raw != null && raw.isNotEmpty && raw.toLowerCase() != 'null') {
      return raw;
    }
  }
  return null;
}

/// Verified bank/cash register card model when a backend register contract is
/// available.
@immutable
class BankCashRegisterRecord {
  final int id;
  final String code;
  final String name;
  final String type;
  final String? accountNumber;
  final int? currentBalancePaise;
  final String accountKey;

  const BankCashRegisterRecord({
    required this.id,
    required this.code,
    required this.name,
    required this.type,
    this.accountNumber,
    this.currentBalancePaise,
    required this.accountKey,
  });

  factory BankCashRegisterRecord.fromReport(
    Map<String, dynamic> row, {
    required String accountKey,
  }) {
    final rawId = row['id'] ?? row['account_id'] ?? row['register_id'];
    final id = int.tryParse((rawId ?? '').toString()) ?? 0;
    final idLabel = rawId?.toString() ?? '';
    return BankCashRegisterRecord(
      id: id,
      code: (row['code'] ?? row['account_code'] ?? idLabel).toString(),
      name:
          (row['name'] ??
                  row['account_name'] ??
                  row['bank_name'] ??
                  (idLabel.isNotEmpty ? idLabel : 'Register'))
              .toString(),
      type: (row['type'] ?? row['account_type'] ?? '').toString(),
      accountNumber: (row['account_number'] ?? row['account_no'])?.toString(),
      currentBalancePaise: _reportMoney(
        row['current_balance'] ?? row['balance'],
        'balance',
      ),
      accountKey: accountKey,
    );
  }
}

/// Request payload for `POST /payments/receive`.
@immutable
class ReceivePaymentRequest {
  final int customerId;
  final int amountPaise;
  final String paymentMode;

  const ReceivePaymentRequest({
    required this.customerId,
    required this.amountPaise,
    required this.paymentMode,
  });

  Map<String, dynamic> toJson() => <String, dynamic>{
    'customer_id': customerId,
    'amount': MoneyAmount.toJsonNumber(amountPaise),
    'payment_mode': paymentMode,
  };
}

/// Request payload for `POST /payments/pay-supplier`.
@immutable
class PaySupplierRequest {
  final int supplierId;
  final int amountPaise;
  final String paymentMode;

  const PaySupplierRequest({
    required this.supplierId,
    required this.amountPaise,
    required this.paymentMode,
  });

  Map<String, dynamic> toJson() => <String, dynamic>{
    'supplier_id': supplierId,
    'amount': MoneyAmount.toJsonNumber(amountPaise),
    'payment_mode': paymentMode,
  };
}

/// Capability/load status distinguishing account selection, loading, real
/// loaded data, errors, and missing backend contracts.
enum PaymentsCapabilityStatus {
  noAccountSelected,
  loading,
  loaded,
  error,
  unavailable,
}

@immutable
class PaymentReportState {
  final PaymentsCapabilityStatus status;
  final String accountKey;
  final PaymentReportSummary? summary;
  final String? errorMessage;

  const PaymentReportState({
    required this.status,
    required this.accountKey,
    this.summary,
    this.errorMessage,
  });

  const PaymentReportState.noAccountSelected()
    : status = PaymentsCapabilityStatus.noAccountSelected,
      accountKey = '',
      summary = null,
      errorMessage = null;

  const PaymentReportState.loading({required this.accountKey})
    : status = PaymentsCapabilityStatus.loading,
      summary = null,
      errorMessage = null;

  const PaymentReportState.loaded({
    required this.accountKey,
    required PaymentReportSummary this.summary,
  }) : status = PaymentsCapabilityStatus.loaded,
       errorMessage = null;

  const PaymentReportState.error({
    required this.accountKey,
    required String this.errorMessage,
  }) : status = PaymentsCapabilityStatus.error,
       summary = null;
}

@immutable
class ScopedCapabilityState<T> {
  final PaymentsCapabilityStatus status;
  final String accountKey;
  final List<T> items;
  final String? errorMessage;
  final String? unavailableReason;
  final String? requiredContract;

  const ScopedCapabilityState({
    required this.status,
    required this.accountKey,
    this.items = const [],
    this.errorMessage,
    this.unavailableReason,
    this.requiredContract,
  });

  const ScopedCapabilityState.noAccountSelected()
    : status = PaymentsCapabilityStatus.noAccountSelected,
      accountKey = '',
      items = const [],
      errorMessage = null,
      unavailableReason = null,
      requiredContract = null;

  const ScopedCapabilityState.loading({required this.accountKey})
    : status = PaymentsCapabilityStatus.loading,
      items = const [],
      errorMessage = null,
      unavailableReason = null,
      requiredContract = null;

  const ScopedCapabilityState.loaded({
    required this.accountKey,
    required this.items,
  }) : status = PaymentsCapabilityStatus.loaded,
       errorMessage = null,
       unavailableReason = null,
       requiredContract = null;

  const ScopedCapabilityState.error({
    required this.accountKey,
    required String this.errorMessage,
  }) : status = PaymentsCapabilityStatus.error,
       items = const [],
       unavailableReason = null,
       requiredContract = null;

  const ScopedCapabilityState.unavailable({
    required this.accountKey,
    required String this.unavailableReason,
    required String this.requiredContract,
  }) : status = PaymentsCapabilityStatus.unavailable,
       items = const [],
       errorMessage = null;
}

/// Typed exception for payment operations with optional field-level validation
/// errors extracted from backend payloads.
class PaymentSubmissionException implements Exception {
  final int statusCode;
  final String message;
  final Map<String, String> fieldErrors;

  const PaymentSubmissionException({
    required this.statusCode,
    required this.message,
    this.fieldErrors = const {},
  });

  @override
  String toString() => 'PaymentSubmissionException($statusCode): $message';
}
