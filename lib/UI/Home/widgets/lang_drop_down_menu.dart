import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:news_app/core/Cubit/language/Language_Cubit.dart';
import 'package:news_app/core/remote/local/prefs_manager.dart';

import '../../../core/resources/ColorsManager.dart';
import '../../../core/resources/StringsManager.dart';

class LangDropDownMenu extends StatelessWidget {
  const LangDropDownMenu({super.key});

  Widget build(BuildContext context) {
    return DropdownButtonFormField<String>(
      isExpanded: true,
      initialValue: PrefsManager.getLang().languageCode,
      icon: Icon(Icons.keyboard_arrow_down_rounded, color: ColorsManager.white),
      dropdownColor: ColorsManager.black,
      decoration: InputDecoration(
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16.r),
          borderSide: BorderSide(
            color: Theme.of(context).colorScheme.onPrimaryContainer,
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16.r),
          borderSide: BorderSide(
            color: Theme.of(context).colorScheme.onPrimaryContainer,
          ),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16.r),
          borderSide: BorderSide(
            color: Theme.of(context).colorScheme.onPrimaryContainer,
          ),
        ),
        disabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16.r),
          borderSide: BorderSide(
            color: Theme.of(context).colorScheme.onPrimaryContainer,
          ),
        ),
      ),
      items: [
        DropdownMenuItem(
          value: "en",
          child: Text(
            StringsManager.english.tr(),
            style: Theme.of(context).textTheme.labelMedium,
          ),
        ),
        DropdownMenuItem(
          value: "ar",
          child: Text(
            StringsManager.arabic.tr(),
            style: Theme.of(context).textTheme.labelMedium,
          ),
        ),
      ],
      onChanged: (value) {
        // handle Lang
        context.read<LanguageCubit>().changeLang(context, value!);
        Navigator.pop(context);
      },
    );
  }
}
