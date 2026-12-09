import 'dart:convert';

ExchangeRate exchangeRateFromJson(String str) =>
    ExchangeRate.fromJson(json.decode(str));

class ExchangeRate {
  String baseCode;
  String timeLastUpdateUtc;
  Map<String, dynamic> rates;

  ExchangeRate({
    required this.baseCode,
    required this.timeLastUpdateUtc,
    required this.rates,
  });

  factory ExchangeRate.fromJson(Map<String, dynamic> json) {
    return ExchangeRate(
      baseCode: json["base_code"],
      timeLastUpdateUtc: json["time_last_update_utc"],
      rates: json["conversion_rates"],
    );
  }
}
  