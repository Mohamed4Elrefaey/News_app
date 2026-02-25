
import 'dart:ui';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/core/Cubit/language/languageState.dart';
import 'package:news_app/core/remote/local/prefs_manager.dart';

class LanguageCubit extends Cubit<LanguageState> {
  LanguageCubit():super(LanguageState(PrefsManager.getLang()));

  Future<void> changeLang( BuildContext context, String langCode) async{
    final Locale locale = Locale(langCode);
    await context.setLocale(locale);
    PrefsManager.saveLang(locale);
    emit(LanguageState(Locale(langCode)));

  }
}