import 'package:intl/intl.dart';

import '../i18n/language_controller.dart';

/// Iisang anyo ng petsa sa buong app: `Agosto 16, 2026`.
class DateFormatter {
  /// Ang ibang wika ay gumagamit ng `package:intl`, na may tamang anyo ng
  /// petsa para sa bawat isa. `null` kapag Filipino o English, o kapag hindi
  /// pa naihahanda ang datos ng wika (gaya sa ilang test).
  static String? _intl(String Function(String locale) format) {
    final language = LanguageController.current;
    if (!language.usesCatalog) return null;
    try {
      return format(language.intlLocale);
    } catch (_) {
      return null;
    }
  }

  /// Pinaikling pangalan ng buwan (1–12) sa wikang hindi Filipino o
  /// English, gaya sa pagpili ng kaarawan; `null` para sa dalawang iyon.
  static String? shortMonthName(int month) =>
      _intl((locale) => DateFormat.LLL(locale).format(DateTime(2000, month)));

  static const List<String> _monthsFil = [
    'Enero',
    'Pebrero',
    'Marso',
    'Abril',
    'Mayo',
    'Hunyo',
    'Hulyo',
    'Agosto',
    'Setyembre',
    'Oktubre',
    'Nobyembre',
    'Disyembre',
  ];

  static const List<String> _monthsEng = [
    'January',
    'February',
    'March',
    'April',
    'May',
    'June',
    'July',
    'August',
    'September',
    'October',
    'November',
    'December',
  ];

  static String longDate(DateTime date) {
    final localized = _intl((l) => DateFormat.yMMMMd(l).format(date));
    if (localized != null) return localized;
    final months = LanguageController.isFilipino ? _monthsFil : _monthsEng;
    return '${months[date.month - 1]} ${date.day}, ${date.year}';
  }

  static const List<String> _weekdaysFil = [
    'Lunes',
    'Martes',
    'Miyerkules',
    'Huwebes',
    'Biyernes',
    'Sabado',
    'Linggo',
  ];

  static const List<String> _weekdaysEng = [
    'Monday',
    'Tuesday',
    'Wednesday',
    'Thursday',
    'Friday',
    'Saturday',
    'Sunday',
  ];

  /// Halimbawa: `Lunes, Setyembre 7`. Walang taon — araw-araw itong nakikita,
  /// at ang taon ay ingay doon.
  static String weekdayAndDay(DateTime date) {
    final localized = _intl((l) => DateFormat.MMMMEEEEd(l).format(date));
    if (localized != null) return localized;
    final weekdays = LanguageController.isFilipino
        ? _weekdaysFil
        : _weekdaysEng;
    final months = LanguageController.isFilipino ? _monthsFil : _monthsEng;
    return '${weekdays[date.weekday - 1]}, '
        '${months[date.month - 1]} ${date.day}';
  }

  /// Buwan at taon lang, mula sa `YYYY-MM`. Nakaimbak nang ganito sa asset
  /// para hindi na kailangang isulat nang dalawang beses sa bawat entry.
  /// Ibinabalik ang mismong `raw` kapag hindi mabasa — mas mabuting makita
  /// ang mali kaysa mawala ang petsa.
  static String monthYear(String raw) {
    final parts = raw.split('-');
    final month = parts.length == 2 ? int.tryParse(parts[1]) : null;
    if (month == null || month < 1 || month > 12) return raw;

    final year = int.tryParse(parts[0]);
    final localized = year == null
        ? null
        : _intl((l) => DateFormat.yMMMM(l).format(DateTime(year, month)));
    if (localized != null) return localized;

    final months = LanguageController.isFilipino ? _monthsFil : _monthsEng;
    return '${months[month - 1]} ${parts[0]}';
  }

  /// Bati ayon sa oras. Ang gabi ay umaabot hanggang madaling-araw dahil
  /// karaniwang gising pa ang magulang sa mga oras na iyon.
  static String timeGreeting(DateTime now) {
    final hour = now.hour;
    if (hour >= 5 && hour < 12) return tr('Magandang umaga', 'Good morning');
    if (hour >= 12 && hour < 18) return tr('Magandang hapon', 'Good afternoon');
    return tr('Magandang gabi', 'Good evening');
  }
}
