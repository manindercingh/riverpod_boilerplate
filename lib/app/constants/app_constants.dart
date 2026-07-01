import 'package:boilerplate_riverpod/shared/widgets/country_code_picker/countries_list.dart';

abstract class AppConstants {
  // -----   App Fonts Family Constants ----- ///

  static const fontFamily = 'WixMadeforText';
  static const defaultEmail = 'user@example.com';
  static const defaultFName = 'Boilerplate';
  static const defaultLName = 'User';

  static Country defaultCountry = Country(
    name: "United States",
    flag: "🇺🇸",
    code: "US",
    dialCode: "+1",
    minLength: 10,
    maxLength: 10,
  );
}
