part of 'helper.dart';

extension BorderRadiusCircular on num {
  BorderRadiusGeometry get circularBorder {
    return BorderRadius.all(Radius.circular(toDouble()));
  }
}

extension ContextExtension on BuildContext {
  double get height => MediaQuery.of(this).size.height;

  double get width => MediaQuery.of(this).size.width;
}

extension UrlCheckExtension on String {
  bool get isURL {
    final pattern =
        r"^((((H|h)(T|t)|(F|f))(T|t)(P|p)((S|s)?))\://)?(www.|[a-zA-Z0-9].)[a-zA-Z0-9\-\.]+\.[a-zA-Z]{2,6}(\:[0-9]{1,5})*(/($|[a-zA-Z0-9\.\,\;\?\'\\\+&amp;%\$#\=~_\-]+))*$";
    final regExp = RegExp(pattern);
    return regExp.hasMatch(this);
  }

  String capitalizeFirst() {
    if (isEmpty) return this;
    return '${this[0].toUpperCase()}${substring(1)}';
  }

  String get trimFirstName {
    final value = trim();

    if (value.isEmpty) return '';

    final firstName = value.split(RegExp(r'\s+')).first;

    return '${firstName[0].toUpperCase()}${firstName.substring(1).toLowerCase()}';
  }
}

extension CurrentUserStringExtension on String? {
  bool get isMe {
    final value = this?.trim();
    final currentUserId = SecureStorageHelper.instance.userId?.trim();

    if (value == null || value.isEmpty) return false;
    if (currentUserId == null || currentUserId.isEmpty) return false;

    return value == currentUserId;
  }
}

extension PatientDobExtension on String {
  int? get ageFromDob {
    final value = trim();
    if (value.isEmpty) return null;

    final parsedDate = DateTime.tryParse(value);
    if (parsedDate == null) return null;

    final today = DateTime.now();
    var age = today.year - parsedDate.year;

    final hasBirthdayPassed =
        today.month > parsedDate.month ||
        (today.month == parsedDate.month && today.day >= parsedDate.day);

    if (!hasBirthdayPassed) {
      age -= 1;
    }

    return age <= 0 ? null : age;
  }
}

extension DelayExtension on num {
  Future<void> delay(VoidCallback callback) async {
    await Future.delayed(Duration(milliseconds: (this * 1000).toInt()));
    callback();
  }
}

extension EmptyPadding on num {
  SizedBox get pixelH => SizedBox(height: toDouble());

  SizedBox get pixelW => SizedBox(width: toDouble());
}

extension ThemeExtension on BuildContext {
  TextTheme get appTextTheme => AppTheme().getTheme().textTheme;

  Color get primaryColor => AppTheme().getTheme().primaryColor;

  ColorScheme get colorScheme => AppTheme().getTheme().colorScheme;

  Brightness get brightness => AppTheme().getTheme().brightness;
}
