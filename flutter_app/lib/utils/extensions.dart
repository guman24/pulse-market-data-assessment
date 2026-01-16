import 'package:intl/intl.dart';

extension FormatNumberWithCommas on num {
  // format double with commas in interval of thousands
  String formatNumberWithCommas() => NumberFormat('#,###.##').format(this);
}

extension FormatShortNumber on int {
  String _formatShortNumber() {
    return switch (abs()) {
      < 1000 => toString(),
      < 1000000 => '${(this / 1000).round()}',
      _ => '${(this / 1000000).round()}',
    };
  }

  String _formatShortFractionalNumber() {
    return switch (abs()) {
      < 1000 => toString(),
      < 1000000 => (this / 1000).toStringAsFixed(1).replaceAll('.0', ''),
      _ => (this / 1000000).toStringAsFixed(1).replaceAll('.0', ''),
    };
  }

  String formatShortNumberWithLetter({bool fractional = false}) {
    final letter = switch (abs()) {
      < 1000 => '',
      < 1000000 => 'k',
      _ => 'M',
    };

    return '${fractional ? _formatShortFractionalNumber() : _formatShortNumber()}$letter';
  }
}
