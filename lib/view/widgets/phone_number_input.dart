import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl_phone_number_field/intl_phone_number_field.dart';
import 'package:my_taxi_app_flutter/core/theme.dart';

class PhoneNumberInput extends StatelessWidget {
  const PhoneNumberInput({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return InternationalPhoneNumberInput(
      height: 56,

      inputFormatters: const [],
      formatter: MaskedInputFormatter('### ### ## ##'),
      initCountry: CountryCodeModel(
          name: "Bangladesh", dial_code: "+880", code: "BD"),
      betweenPadding: 23,
      onInputChanged: (phone) {
        print(phone.code);
        print(phone.dial_code);
        print(phone.number);
        print(phone.rawFullNumber);
        print(phone.rawNumber);
        print(phone.rawDialCode);
      },

      dialogConfig: DialogConfig(
        backgroundColor:  white,
        searchBoxBackgroundColor: Colors.grey.shade100,
        searchBoxIconColor: Colors.black54,
        countryItemHeight: 55,
        topBarColor: mainBlue,
        selectedItemColor: Colors.grey.shade200,
        selectedIcon: Padding(
          padding: const EdgeInsets.only(left: 10),
          child: Image.asset(
            "assets/check.png",
            width: 20,
            fit: BoxFit.fitWidth,
          ),
        ),
        textStyle: Theme.of(context).textTheme.bodyMedium,
        searchBoxTextStyle: Theme.of(context).textTheme.bodyLarge,
        searchBoxHintStyle: Theme.of(context).textTheme.bodyMedium,
      ),
      countryConfig: CountryConfig(
        decoration: BoxDecoration(
          color: white ,
          borderRadius: BorderRadius.circular(99.r),
        ),
        noFlag: false,
        textStyle: Theme.of(context).textTheme.bodyMedium!.copyWith(
          color: darkBlue,
        ),
      ),
      validator: (number) {
        if (number.number.isEmpty) {
          return "The phone number cannot be left emptyssss";
        }
        return null;
      },
      phoneConfig: PhoneConfig(
        focusedColor: Colors.transparent,
        enabledColor: Colors.transparent,
        errorColor: Colors.transparent,
        labelStyle: null,
        labelText: null,
        floatingLabelStyle: null,
        focusNode: null,
        radius: 99.r,
        decoration: BoxDecoration(
            color: white,
            borderRadius: BorderRadius.circular(99.r),
            border: null
        ),
        popUpErrorText: true,
        autoFocus: false,
        showCursor: true,
        textInputAction: TextInputAction.done,
        autovalidateMode: AutovalidateMode.onUserInteraction,
        errorTextMaxLength: 2,
        errorPadding: const EdgeInsets.only(top: 14),
        errorStyle: Theme.of(context).textTheme.bodySmall!.copyWith(color:Colors.red,fontSize: 12),
        textStyle: Theme.of(context).textTheme.bodyMedium!.copyWith(
            color: darkBlue
        ),
        hintStyle: Theme.of(context).textTheme.bodyMedium!.copyWith(color:Colors.grey.shade500,fontWeight: FontWeight.w600),
      ),
    );
  }
}