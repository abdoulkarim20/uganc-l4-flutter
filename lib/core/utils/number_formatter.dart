import 'package:intl/intl.dart';

final _numberFormat = NumberFormat.decimalPattern('fr_FR');

String formatNumber(Object? value) {
  final number = value is num ? value : num.tryParse(value?.toString() ?? '');
  if (number == null) return '0';
  return _numberFormat
      .format(number)
      .replaceAll('\u00A0', ' ')
      .replaceAll('\u202F', ' ');
}
