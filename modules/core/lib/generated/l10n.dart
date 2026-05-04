// GENERATED CODE - DO NOT MODIFY BY HAND
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'intl/messages_all.dart';

// **************************************************************************
// Generator: Flutter Intl IDE plugin
// Made by Localizely
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, lines_longer_than_80_chars
// ignore_for_file: join_return_with_assignment, prefer_final_in_for_each
// ignore_for_file: avoid_redundant_argument_values, avoid_escaping_inner_quotes

class CoreStrings {
  CoreStrings();

  static CoreStrings? _current;

  static CoreStrings get current {
    assert(
      _current != null,
      'No instance of CoreStrings was loaded. Try to initialize the CoreStrings delegate before accessing CoreStrings.current.',
    );
    return _current!;
  }

  static const AppLocalizationDelegate delegate = AppLocalizationDelegate();

  static Future<CoreStrings> load(Locale locale) {
    final name = (locale.countryCode?.isEmpty ?? false)
        ? locale.languageCode
        : locale.toString();
    final localeName = Intl.canonicalizedLocale(name);
    return initializeMessages(localeName).then((_) {
      Intl.defaultLocale = localeName;
      final instance = CoreStrings();
      CoreStrings._current = instance;

      return instance;
    });
  }

  static CoreStrings of(BuildContext context) {
    final instance = CoreStrings.maybeOf(context);
    assert(
      instance != null,
      'No instance of CoreStrings present in the widget tree. Did you add CoreStrings.delegate in localizationsDelegates?',
    );
    return instance!;
  }

  static CoreStrings? maybeOf(BuildContext context) {
    return Localizations.of<CoreStrings>(context, CoreStrings);
  }

  /// `Field is empty.`
  String get generic_required_field_validation_field_is_empty {
    return Intl.message(
      'Field is empty.',
      name: 'generic_required_field_validation_field_is_empty',
      desc: '',
      args: [],
    );
  }

  /// `Password doesn’t meet the requirements`
  String get generic_password_field_validation_password_is_too_weak {
    return Intl.message(
      'Password doesn’t meet the requirements',
      name: 'generic_password_field_validation_password_is_too_weak',
      desc: '',
      args: [],
    );
  }

  /// `Field can’t be empty.`
  String get generic_password_field_validation_password_is_empty {
    return Intl.message(
      'Field can’t be empty.',
      name: 'generic_password_field_validation_password_is_empty',
      desc: '',
      args: [],
    );
  }

  /// `Incorrect email format`
  String get generic_email_field_validation_email_is_invalid {
    return Intl.message(
      'Incorrect email format',
      name: 'generic_email_field_validation_email_is_invalid',
      desc: '',
      args: [],
    );
  }

  /// `Email field can’t be empty.`
  String get generic_email_field_validation_email_is_empty {
    return Intl.message(
      'Email field can’t be empty.',
      name: 'generic_email_field_validation_email_is_empty',
      desc: '',
      args: [],
    );
  }

  /// `English`
  String get generic_language_name_english {
    return Intl.message(
      'English',
      name: 'generic_language_name_english',
      desc: '',
      args: [],
    );
  }

  /// `Thai`
  String get generic_language_name_thai {
    return Intl.message(
      'Thai',
      name: 'generic_language_name_thai',
      desc: '',
      args: [],
    );
  }

  /// `Indonesian`
  String get generic_language_name_indonesian {
    return Intl.message(
      'Indonesian',
      name: 'generic_language_name_indonesian',
      desc: '',
      args: [],
    );
  }

  /// `Learn something new`
  String get generic_goal_wellness {
    return Intl.message(
      'Learn something new',
      name: 'generic_goal_wellness',
      desc: '',
      args: [],
    );
  }

  /// `Grow emotionally and mentally`
  String get generic_goal_growth {
    return Intl.message(
      'Grow emotionally and mentally',
      name: 'generic_goal_growth',
      desc: '',
      args: [],
    );
  }

  /// `Find calm and balance`
  String get generic_goal_peace {
    return Intl.message(
      'Find calm and balance',
      name: 'generic_goal_peace',
      desc: '',
      args: [],
    );
  }

  /// `Be kinder to myself`
  String get generic_goal_kindness {
    return Intl.message(
      'Be kinder to myself',
      name: 'generic_goal_kindness',
      desc: '',
      args: [],
    );
  }

  /// `Seek meaning and inspiration`
  String get generic_goal_purpose {
    return Intl.message(
      'Seek meaning and inspiration',
      name: 'generic_goal_purpose',
      desc: '',
      args: [],
    );
  }

  /// `Chinese Buddhism`
  String get belief_system_chinese_buddhism {
    return Intl.message(
      'Chinese Buddhism',
      name: 'belief_system_chinese_buddhism',
      desc: '',
      args: [],
    );
  }

  /// `Thai Buddhism`
  String get belief_system_thai_buddhism {
    return Intl.message(
      'Thai Buddhism',
      name: 'belief_system_thai_buddhism',
      desc: '',
      args: [],
    );
  }

  /// `Hinduism`
  String get belief_system_hinduism {
    return Intl.message(
      'Hinduism',
      name: 'belief_system_hinduism',
      desc: '',
      args: [],
    );
  }

  /// `Islam`
  String get belief_system_islam {
    return Intl.message(
      'Islam',
      name: 'belief_system_islam',
      desc: '',
      args: [],
    );
  }

  /// `Christianity`
  String get belief_system_christianity {
    return Intl.message(
      'Christianity',
      name: 'belief_system_christianity',
      desc: '',
      args: [],
    );
  }

  /// `Other / Prefer not to say`
  String get belief_system_other {
    return Intl.message(
      'Other / Prefer not to say',
      name: 'belief_system_other',
      desc: '',
      args: [],
    );
  }

  /// `Afghanistan`
  String get country_name_afghanistan {
    return Intl.message(
      'Afghanistan',
      name: 'country_name_afghanistan',
      desc: '',
      args: [],
    );
  }

  /// `Aland Islands`
  String get country_name_alandislands {
    return Intl.message(
      'Aland Islands',
      name: 'country_name_alandislands',
      desc: '',
      args: [],
    );
  }

  /// `Albania`
  String get country_name_albania {
    return Intl.message(
      'Albania',
      name: 'country_name_albania',
      desc: '',
      args: [],
    );
  }

  /// `Algeria`
  String get country_name_algeria {
    return Intl.message(
      'Algeria',
      name: 'country_name_algeria',
      desc: '',
      args: [],
    );
  }

  /// `American Samoa`
  String get country_name_americansamoa {
    return Intl.message(
      'American Samoa',
      name: 'country_name_americansamoa',
      desc: '',
      args: [],
    );
  }

  /// `Andorra`
  String get country_name_andorra {
    return Intl.message(
      'Andorra',
      name: 'country_name_andorra',
      desc: '',
      args: [],
    );
  }

  /// `Angola`
  String get country_name_angola {
    return Intl.message(
      'Angola',
      name: 'country_name_angola',
      desc: '',
      args: [],
    );
  }

  /// `Anguilla`
  String get country_name_anguilla {
    return Intl.message(
      'Anguilla',
      name: 'country_name_anguilla',
      desc: '',
      args: [],
    );
  }

  /// `Antarctica`
  String get country_name_antarctica {
    return Intl.message(
      'Antarctica',
      name: 'country_name_antarctica',
      desc: '',
      args: [],
    );
  }

  /// `Antigua and Barbuda`
  String get country_name_antiguaandbarbuda {
    return Intl.message(
      'Antigua and Barbuda',
      name: 'country_name_antiguaandbarbuda',
      desc: '',
      args: [],
    );
  }

  /// `Argentina`
  String get country_name_argentina {
    return Intl.message(
      'Argentina',
      name: 'country_name_argentina',
      desc: '',
      args: [],
    );
  }

  /// `Armenia`
  String get country_name_armenia {
    return Intl.message(
      'Armenia',
      name: 'country_name_armenia',
      desc: '',
      args: [],
    );
  }

  /// `Aruba`
  String get country_name_aruba {
    return Intl.message(
      'Aruba',
      name: 'country_name_aruba',
      desc: '',
      args: [],
    );
  }

  /// `Australia`
  String get country_name_australia {
    return Intl.message(
      'Australia',
      name: 'country_name_australia',
      desc: '',
      args: [],
    );
  }

  /// `Austria`
  String get country_name_austria {
    return Intl.message(
      'Austria',
      name: 'country_name_austria',
      desc: '',
      args: [],
    );
  }

  /// `Azerbaijan`
  String get country_name_azerbaijan {
    return Intl.message(
      'Azerbaijan',
      name: 'country_name_azerbaijan',
      desc: '',
      args: [],
    );
  }

  /// `Bahamas`
  String get country_name_bahamas {
    return Intl.message(
      'Bahamas',
      name: 'country_name_bahamas',
      desc: '',
      args: [],
    );
  }

  /// `Bahrain`
  String get country_name_bahrain {
    return Intl.message(
      'Bahrain',
      name: 'country_name_bahrain',
      desc: '',
      args: [],
    );
  }

  /// `Bangladesh`
  String get country_name_bangladesh {
    return Intl.message(
      'Bangladesh',
      name: 'country_name_bangladesh',
      desc: '',
      args: [],
    );
  }

  /// `Barbados`
  String get country_name_barbados {
    return Intl.message(
      'Barbados',
      name: 'country_name_barbados',
      desc: '',
      args: [],
    );
  }

  /// `Belarus`
  String get country_name_belarus {
    return Intl.message(
      'Belarus',
      name: 'country_name_belarus',
      desc: '',
      args: [],
    );
  }

  /// `Belgium`
  String get country_name_belgium {
    return Intl.message(
      'Belgium',
      name: 'country_name_belgium',
      desc: '',
      args: [],
    );
  }

  /// `Belize`
  String get country_name_belize {
    return Intl.message(
      'Belize',
      name: 'country_name_belize',
      desc: '',
      args: [],
    );
  }

  /// `Benin`
  String get country_name_benin {
    return Intl.message(
      'Benin',
      name: 'country_name_benin',
      desc: '',
      args: [],
    );
  }

  /// `Bermuda`
  String get country_name_bermuda {
    return Intl.message(
      'Bermuda',
      name: 'country_name_bermuda',
      desc: '',
      args: [],
    );
  }

  /// `Bhutan`
  String get country_name_bhutan {
    return Intl.message(
      'Bhutan',
      name: 'country_name_bhutan',
      desc: '',
      args: [],
    );
  }

  /// `Bolivia`
  String get country_name_bolivia {
    return Intl.message(
      'Bolivia',
      name: 'country_name_bolivia',
      desc: '',
      args: [],
    );
  }

  /// `Bonaire Sint Eustatius and Saba`
  String get country_name_bonairesinteustatiusandsaba {
    return Intl.message(
      'Bonaire Sint Eustatius and Saba',
      name: 'country_name_bonairesinteustatiusandsaba',
      desc: '',
      args: [],
    );
  }

  /// `Bosnia and Herzegovina`
  String get country_name_bosniaandherzegovina {
    return Intl.message(
      'Bosnia and Herzegovina',
      name: 'country_name_bosniaandherzegovina',
      desc: '',
      args: [],
    );
  }

  /// `Botswana`
  String get country_name_botswana {
    return Intl.message(
      'Botswana',
      name: 'country_name_botswana',
      desc: '',
      args: [],
    );
  }

  /// `Bouvet Island`
  String get country_name_bouvetisland {
    return Intl.message(
      'Bouvet Island',
      name: 'country_name_bouvetisland',
      desc: '',
      args: [],
    );
  }

  /// `Brazil`
  String get country_name_brazil {
    return Intl.message(
      'Brazil',
      name: 'country_name_brazil',
      desc: '',
      args: [],
    );
  }

  /// `British Indian Ocean Territory`
  String get country_name_britishindianoceanterritory {
    return Intl.message(
      'British Indian Ocean Territory',
      name: 'country_name_britishindianoceanterritory',
      desc: '',
      args: [],
    );
  }

  /// `Brunei Darussalam`
  String get country_name_bruneidarussalam {
    return Intl.message(
      'Brunei Darussalam',
      name: 'country_name_bruneidarussalam',
      desc: '',
      args: [],
    );
  }

  /// `Bulgaria`
  String get country_name_bulgaria {
    return Intl.message(
      'Bulgaria',
      name: 'country_name_bulgaria',
      desc: '',
      args: [],
    );
  }

  /// `Burkina Faso`
  String get country_name_burkinafaso {
    return Intl.message(
      'Burkina Faso',
      name: 'country_name_burkinafaso',
      desc: '',
      args: [],
    );
  }

  /// `Burundi`
  String get country_name_burundi {
    return Intl.message(
      'Burundi',
      name: 'country_name_burundi',
      desc: '',
      args: [],
    );
  }

  /// `Cambodia`
  String get country_name_cambodia {
    return Intl.message(
      'Cambodia',
      name: 'country_name_cambodia',
      desc: '',
      args: [],
    );
  }

  /// `Cameroon`
  String get country_name_cameroon {
    return Intl.message(
      'Cameroon',
      name: 'country_name_cameroon',
      desc: '',
      args: [],
    );
  }

  /// `Canada`
  String get country_name_canada {
    return Intl.message(
      'Canada',
      name: 'country_name_canada',
      desc: '',
      args: [],
    );
  }

  /// `Cape Verde`
  String get country_name_capeverde {
    return Intl.message(
      'Cape Verde',
      name: 'country_name_capeverde',
      desc: '',
      args: [],
    );
  }

  /// `Cayman Islands`
  String get country_name_caymanislands {
    return Intl.message(
      'Cayman Islands',
      name: 'country_name_caymanislands',
      desc: '',
      args: [],
    );
  }

  /// `Central African Republic`
  String get country_name_centralafricanrepublic {
    return Intl.message(
      'Central African Republic',
      name: 'country_name_centralafricanrepublic',
      desc: '',
      args: [],
    );
  }

  /// `Chad`
  String get country_name_chad {
    return Intl.message('Chad', name: 'country_name_chad', desc: '', args: []);
  }

  /// `Chile`
  String get country_name_chile {
    return Intl.message(
      'Chile',
      name: 'country_name_chile',
      desc: '',
      args: [],
    );
  }

  /// `China`
  String get country_name_china {
    return Intl.message(
      'China',
      name: 'country_name_china',
      desc: '',
      args: [],
    );
  }

  /// `Christmas Island`
  String get country_name_christmasisland {
    return Intl.message(
      'Christmas Island',
      name: 'country_name_christmasisland',
      desc: '',
      args: [],
    );
  }

  /// `Cocos Keeling Islands`
  String get country_name_cocoskeelingislands {
    return Intl.message(
      'Cocos Keeling Islands',
      name: 'country_name_cocoskeelingislands',
      desc: '',
      args: [],
    );
  }

  /// `Colombia`
  String get country_name_colombia {
    return Intl.message(
      'Colombia',
      name: 'country_name_colombia',
      desc: '',
      args: [],
    );
  }

  /// `Comoros`
  String get country_name_comoros {
    return Intl.message(
      'Comoros',
      name: 'country_name_comoros',
      desc: '',
      args: [],
    );
  }

  /// `Republic of The Congo`
  String get country_name_republicofthecongo {
    return Intl.message(
      'Republic of The Congo',
      name: 'country_name_republicofthecongo',
      desc: '',
      args: [],
    );
  }

  /// `Democratic Republic of The Congo`
  String get country_name_democraticrepublicofthecongo {
    return Intl.message(
      'Democratic Republic of The Congo',
      name: 'country_name_democraticrepublicofthecongo',
      desc: '',
      args: [],
    );
  }

  /// `Cook Islands`
  String get country_name_cookislands {
    return Intl.message(
      'Cook Islands',
      name: 'country_name_cookislands',
      desc: '',
      args: [],
    );
  }

  /// `Costa Rica`
  String get country_name_costarica {
    return Intl.message(
      'Costa Rica',
      name: 'country_name_costarica',
      desc: '',
      args: [],
    );
  }

  /// `Cote D Ivoire`
  String get country_name_cotedivoire {
    return Intl.message(
      'Cote D Ivoire',
      name: 'country_name_cotedivoire',
      desc: '',
      args: [],
    );
  }

  /// `Croatia`
  String get country_name_croatia {
    return Intl.message(
      'Croatia',
      name: 'country_name_croatia',
      desc: '',
      args: [],
    );
  }

  /// `Cuba`
  String get country_name_cuba {
    return Intl.message('Cuba', name: 'country_name_cuba', desc: '', args: []);
  }

  /// `Curacao`
  String get country_name_curacao {
    return Intl.message(
      'Curacao',
      name: 'country_name_curacao',
      desc: '',
      args: [],
    );
  }

  /// `Cyprus`
  String get country_name_cyprus {
    return Intl.message(
      'Cyprus',
      name: 'country_name_cyprus',
      desc: '',
      args: [],
    );
  }

  /// `Czechia`
  String get country_name_czechia {
    return Intl.message(
      'Czechia',
      name: 'country_name_czechia',
      desc: '',
      args: [],
    );
  }

  /// `Denmark`
  String get country_name_denmark {
    return Intl.message(
      'Denmark',
      name: 'country_name_denmark',
      desc: '',
      args: [],
    );
  }

  /// `Djibouti`
  String get country_name_djibouti {
    return Intl.message(
      'Djibouti',
      name: 'country_name_djibouti',
      desc: '',
      args: [],
    );
  }

  /// `Dominica`
  String get country_name_dominica {
    return Intl.message(
      'Dominica',
      name: 'country_name_dominica',
      desc: '',
      args: [],
    );
  }

  /// `Dominican Republic`
  String get country_name_dominicanrepublic {
    return Intl.message(
      'Dominican Republic',
      name: 'country_name_dominicanrepublic',
      desc: '',
      args: [],
    );
  }

  /// `Ecuador`
  String get country_name_ecuador {
    return Intl.message(
      'Ecuador',
      name: 'country_name_ecuador',
      desc: '',
      args: [],
    );
  }

  /// `Egypt`
  String get country_name_egypt {
    return Intl.message(
      'Egypt',
      name: 'country_name_egypt',
      desc: '',
      args: [],
    );
  }

  /// `El Salvador`
  String get country_name_elsalvador {
    return Intl.message(
      'El Salvador',
      name: 'country_name_elsalvador',
      desc: '',
      args: [],
    );
  }

  /// `Equatorial Guinea`
  String get country_name_equatorialguinea {
    return Intl.message(
      'Equatorial Guinea',
      name: 'country_name_equatorialguinea',
      desc: '',
      args: [],
    );
  }

  /// `Eritrea`
  String get country_name_eritrea {
    return Intl.message(
      'Eritrea',
      name: 'country_name_eritrea',
      desc: '',
      args: [],
    );
  }

  /// `Estonia`
  String get country_name_estonia {
    return Intl.message(
      'Estonia',
      name: 'country_name_estonia',
      desc: '',
      args: [],
    );
  }

  /// `Ethiopia`
  String get country_name_ethiopia {
    return Intl.message(
      'Ethiopia',
      name: 'country_name_ethiopia',
      desc: '',
      args: [],
    );
  }

  /// `Falkland Islands`
  String get country_name_falklandislands {
    return Intl.message(
      'Falkland Islands',
      name: 'country_name_falklandislands',
      desc: '',
      args: [],
    );
  }

  /// `Faroe Islands`
  String get country_name_faroeislands {
    return Intl.message(
      'Faroe Islands',
      name: 'country_name_faroeislands',
      desc: '',
      args: [],
    );
  }

  /// `Fiji`
  String get country_name_fiji {
    return Intl.message('Fiji', name: 'country_name_fiji', desc: '', args: []);
  }

  /// `Finland`
  String get country_name_finland {
    return Intl.message(
      'Finland',
      name: 'country_name_finland',
      desc: '',
      args: [],
    );
  }

  /// `France`
  String get country_name_france {
    return Intl.message(
      'France',
      name: 'country_name_france',
      desc: '',
      args: [],
    );
  }

  /// `French Guiana`
  String get country_name_frenchguiana {
    return Intl.message(
      'French Guiana',
      name: 'country_name_frenchguiana',
      desc: '',
      args: [],
    );
  }

  /// `French Polynesia`
  String get country_name_frenchpolynesia {
    return Intl.message(
      'French Polynesia',
      name: 'country_name_frenchpolynesia',
      desc: '',
      args: [],
    );
  }

  /// `French Southern Territories`
  String get country_name_frenchsouthernterritories {
    return Intl.message(
      'French Southern Territories',
      name: 'country_name_frenchsouthernterritories',
      desc: '',
      args: [],
    );
  }

  /// `Gabon`
  String get country_name_gabon {
    return Intl.message(
      'Gabon',
      name: 'country_name_gabon',
      desc: '',
      args: [],
    );
  }

  /// `Gambia`
  String get country_name_gambia {
    return Intl.message(
      'Gambia',
      name: 'country_name_gambia',
      desc: '',
      args: [],
    );
  }

  /// `Georgia`
  String get country_name_georgia {
    return Intl.message(
      'Georgia',
      name: 'country_name_georgia',
      desc: '',
      args: [],
    );
  }

  /// `Germany`
  String get country_name_germany {
    return Intl.message(
      'Germany',
      name: 'country_name_germany',
      desc: '',
      args: [],
    );
  }

  /// `Ghana`
  String get country_name_ghana {
    return Intl.message(
      'Ghana',
      name: 'country_name_ghana',
      desc: '',
      args: [],
    );
  }

  /// `Gibraltar`
  String get country_name_gibraltar {
    return Intl.message(
      'Gibraltar',
      name: 'country_name_gibraltar',
      desc: '',
      args: [],
    );
  }

  /// `Greece`
  String get country_name_greece {
    return Intl.message(
      'Greece',
      name: 'country_name_greece',
      desc: '',
      args: [],
    );
  }

  /// `Greenland`
  String get country_name_greenland {
    return Intl.message(
      'Greenland',
      name: 'country_name_greenland',
      desc: '',
      args: [],
    );
  }

  /// `Grenada`
  String get country_name_grenada {
    return Intl.message(
      'Grenada',
      name: 'country_name_grenada',
      desc: '',
      args: [],
    );
  }

  /// `Guadeloupe`
  String get country_name_guadeloupe {
    return Intl.message(
      'Guadeloupe',
      name: 'country_name_guadeloupe',
      desc: '',
      args: [],
    );
  }

  /// `Guam`
  String get country_name_guam {
    return Intl.message('Guam', name: 'country_name_guam', desc: '', args: []);
  }

  /// `Guatemala`
  String get country_name_guatemala {
    return Intl.message(
      'Guatemala',
      name: 'country_name_guatemala',
      desc: '',
      args: [],
    );
  }

  /// `Guernsey`
  String get country_name_guernsey {
    return Intl.message(
      'Guernsey',
      name: 'country_name_guernsey',
      desc: '',
      args: [],
    );
  }

  /// `Guinea`
  String get country_name_guinea {
    return Intl.message(
      'Guinea',
      name: 'country_name_guinea',
      desc: '',
      args: [],
    );
  }

  /// `Guinea Bissau`
  String get country_name_guineabissau {
    return Intl.message(
      'Guinea Bissau',
      name: 'country_name_guineabissau',
      desc: '',
      args: [],
    );
  }

  /// `Guyana`
  String get country_name_guyana {
    return Intl.message(
      'Guyana',
      name: 'country_name_guyana',
      desc: '',
      args: [],
    );
  }

  /// `Haiti`
  String get country_name_haiti {
    return Intl.message(
      'Haiti',
      name: 'country_name_haiti',
      desc: '',
      args: [],
    );
  }

  /// `Heard Island and McDonald Islands`
  String get country_name_heardislandandmcdonaldislands {
    return Intl.message(
      'Heard Island and McDonald Islands',
      name: 'country_name_heardislandandmcdonaldislands',
      desc: '',
      args: [],
    );
  }

  /// `Holy See`
  String get country_name_holysee {
    return Intl.message(
      'Holy See',
      name: 'country_name_holysee',
      desc: '',
      args: [],
    );
  }

  /// `Honduras`
  String get country_name_honduras {
    return Intl.message(
      'Honduras',
      name: 'country_name_honduras',
      desc: '',
      args: [],
    );
  }

  /// `Hong Kong`
  String get country_name_hongkong {
    return Intl.message(
      'Hong Kong',
      name: 'country_name_hongkong',
      desc: '',
      args: [],
    );
  }

  /// `Hungary`
  String get country_name_hungary {
    return Intl.message(
      'Hungary',
      name: 'country_name_hungary',
      desc: '',
      args: [],
    );
  }

  /// `Iceland`
  String get country_name_iceland {
    return Intl.message(
      'Iceland',
      name: 'country_name_iceland',
      desc: '',
      args: [],
    );
  }

  /// `India`
  String get country_name_india {
    return Intl.message(
      'India',
      name: 'country_name_india',
      desc: '',
      args: [],
    );
  }

  /// `Indonesia`
  String get country_name_indonesia {
    return Intl.message(
      'Indonesia',
      name: 'country_name_indonesia',
      desc: '',
      args: [],
    );
  }

  /// `Iran`
  String get country_name_iran {
    return Intl.message('Iran', name: 'country_name_iran', desc: '', args: []);
  }

  /// `Iraq`
  String get country_name_iraq {
    return Intl.message('Iraq', name: 'country_name_iraq', desc: '', args: []);
  }

  /// `Ireland`
  String get country_name_ireland {
    return Intl.message(
      'Ireland',
      name: 'country_name_ireland',
      desc: '',
      args: [],
    );
  }

  /// `Isle of Man`
  String get country_name_isleofman {
    return Intl.message(
      'Isle of Man',
      name: 'country_name_isleofman',
      desc: '',
      args: [],
    );
  }

  /// `Israel`
  String get country_name_israel {
    return Intl.message(
      'Israel',
      name: 'country_name_israel',
      desc: '',
      args: [],
    );
  }

  /// `Italy`
  String get country_name_italy {
    return Intl.message(
      'Italy',
      name: 'country_name_italy',
      desc: '',
      args: [],
    );
  }

  /// `Jamaica`
  String get country_name_jamaica {
    return Intl.message(
      'Jamaica',
      name: 'country_name_jamaica',
      desc: '',
      args: [],
    );
  }

  /// `Japan`
  String get country_name_japan {
    return Intl.message(
      'Japan',
      name: 'country_name_japan',
      desc: '',
      args: [],
    );
  }

  /// `Jersey`
  String get country_name_jersey {
    return Intl.message(
      'Jersey',
      name: 'country_name_jersey',
      desc: '',
      args: [],
    );
  }

  /// `Jordan`
  String get country_name_jordan {
    return Intl.message(
      'Jordan',
      name: 'country_name_jordan',
      desc: '',
      args: [],
    );
  }

  /// `Kazakhstan`
  String get country_name_kazakhstan {
    return Intl.message(
      'Kazakhstan',
      name: 'country_name_kazakhstan',
      desc: '',
      args: [],
    );
  }

  /// `Kenya`
  String get country_name_kenya {
    return Intl.message(
      'Kenya',
      name: 'country_name_kenya',
      desc: '',
      args: [],
    );
  }

  /// `Kiribati`
  String get country_name_kiribati {
    return Intl.message(
      'Kiribati',
      name: 'country_name_kiribati',
      desc: '',
      args: [],
    );
  }

  /// `South Korea`
  String get country_name_southkorea {
    return Intl.message(
      'South Korea',
      name: 'country_name_southkorea',
      desc: '',
      args: [],
    );
  }

  /// `North Korea`
  String get country_name_northkorea {
    return Intl.message(
      'North Korea',
      name: 'country_name_northkorea',
      desc: '',
      args: [],
    );
  }

  /// `Kuwait`
  String get country_name_kuwait {
    return Intl.message(
      'Kuwait',
      name: 'country_name_kuwait',
      desc: '',
      args: [],
    );
  }

  /// `Kyrgyzstan`
  String get country_name_kyrgyzstan {
    return Intl.message(
      'Kyrgyzstan',
      name: 'country_name_kyrgyzstan',
      desc: '',
      args: [],
    );
  }

  /// `Laos`
  String get country_name_laos {
    return Intl.message('Laos', name: 'country_name_laos', desc: '', args: []);
  }

  /// `Latvia`
  String get country_name_latvia {
    return Intl.message(
      'Latvia',
      name: 'country_name_latvia',
      desc: '',
      args: [],
    );
  }

  /// `Lebanon`
  String get country_name_lebanon {
    return Intl.message(
      'Lebanon',
      name: 'country_name_lebanon',
      desc: '',
      args: [],
    );
  }

  /// `Lesotho`
  String get country_name_lesotho {
    return Intl.message(
      'Lesotho',
      name: 'country_name_lesotho',
      desc: '',
      args: [],
    );
  }

  /// `Liberia`
  String get country_name_liberia {
    return Intl.message(
      'Liberia',
      name: 'country_name_liberia',
      desc: '',
      args: [],
    );
  }

  /// `Libya`
  String get country_name_libya {
    return Intl.message(
      'Libya',
      name: 'country_name_libya',
      desc: '',
      args: [],
    );
  }

  /// `Liechtenstein`
  String get country_name_liechtenstein {
    return Intl.message(
      'Liechtenstein',
      name: 'country_name_liechtenstein',
      desc: '',
      args: [],
    );
  }

  /// `Lithuania`
  String get country_name_lithuania {
    return Intl.message(
      'Lithuania',
      name: 'country_name_lithuania',
      desc: '',
      args: [],
    );
  }

  /// `Luxembourg`
  String get country_name_luxembourg {
    return Intl.message(
      'Luxembourg',
      name: 'country_name_luxembourg',
      desc: '',
      args: [],
    );
  }

  /// `Macao`
  String get country_name_macao {
    return Intl.message(
      'Macao',
      name: 'country_name_macao',
      desc: '',
      args: [],
    );
  }

  /// `North Macedonia`
  String get country_name_northmacedonia {
    return Intl.message(
      'North Macedonia',
      name: 'country_name_northmacedonia',
      desc: '',
      args: [],
    );
  }

  /// `Madagascar`
  String get country_name_madagascar {
    return Intl.message(
      'Madagascar',
      name: 'country_name_madagascar',
      desc: '',
      args: [],
    );
  }

  /// `Malawi`
  String get country_name_malawi {
    return Intl.message(
      'Malawi',
      name: 'country_name_malawi',
      desc: '',
      args: [],
    );
  }

  /// `Malaysia`
  String get country_name_malaysia {
    return Intl.message(
      'Malaysia',
      name: 'country_name_malaysia',
      desc: '',
      args: [],
    );
  }

  /// `Maldives`
  String get country_name_maldives {
    return Intl.message(
      'Maldives',
      name: 'country_name_maldives',
      desc: '',
      args: [],
    );
  }

  /// `Mali`
  String get country_name_mali {
    return Intl.message('Mali', name: 'country_name_mali', desc: '', args: []);
  }

  /// `Malta`
  String get country_name_malta {
    return Intl.message(
      'Malta',
      name: 'country_name_malta',
      desc: '',
      args: [],
    );
  }

  /// `Marshall Islands`
  String get country_name_marshallislands {
    return Intl.message(
      'Marshall Islands',
      name: 'country_name_marshallislands',
      desc: '',
      args: [],
    );
  }

  /// `Martinique`
  String get country_name_martinique {
    return Intl.message(
      'Martinique',
      name: 'country_name_martinique',
      desc: '',
      args: [],
    );
  }

  /// `Mauritania`
  String get country_name_mauritania {
    return Intl.message(
      'Mauritania',
      name: 'country_name_mauritania',
      desc: '',
      args: [],
    );
  }

  /// `Mauritius`
  String get country_name_mauritius {
    return Intl.message(
      'Mauritius',
      name: 'country_name_mauritius',
      desc: '',
      args: [],
    );
  }

  /// `Mayotte`
  String get country_name_mayotte {
    return Intl.message(
      'Mayotte',
      name: 'country_name_mayotte',
      desc: '',
      args: [],
    );
  }

  /// `Mexico`
  String get country_name_mexico {
    return Intl.message(
      'Mexico',
      name: 'country_name_mexico',
      desc: '',
      args: [],
    );
  }

  /// `Micronesia`
  String get country_name_micronesia {
    return Intl.message(
      'Micronesia',
      name: 'country_name_micronesia',
      desc: '',
      args: [],
    );
  }

  /// `Moldova`
  String get country_name_moldova {
    return Intl.message(
      'Moldova',
      name: 'country_name_moldova',
      desc: '',
      args: [],
    );
  }

  /// `Monaco`
  String get country_name_monaco {
    return Intl.message(
      'Monaco',
      name: 'country_name_monaco',
      desc: '',
      args: [],
    );
  }

  /// `Mongolia`
  String get country_name_mongolia {
    return Intl.message(
      'Mongolia',
      name: 'country_name_mongolia',
      desc: '',
      args: [],
    );
  }

  /// `Montenegro`
  String get country_name_montenegro {
    return Intl.message(
      'Montenegro',
      name: 'country_name_montenegro',
      desc: '',
      args: [],
    );
  }

  /// `Montserrat`
  String get country_name_montserrat {
    return Intl.message(
      'Montserrat',
      name: 'country_name_montserrat',
      desc: '',
      args: [],
    );
  }

  /// `Morocco`
  String get country_name_morocco {
    return Intl.message(
      'Morocco',
      name: 'country_name_morocco',
      desc: '',
      args: [],
    );
  }

  /// `Mozambique`
  String get country_name_mozambique {
    return Intl.message(
      'Mozambique',
      name: 'country_name_mozambique',
      desc: '',
      args: [],
    );
  }

  /// `Myanmar`
  String get country_name_myanmar {
    return Intl.message(
      'Myanmar',
      name: 'country_name_myanmar',
      desc: '',
      args: [],
    );
  }

  /// `Namibia`
  String get country_name_namibia {
    return Intl.message(
      'Namibia',
      name: 'country_name_namibia',
      desc: '',
      args: [],
    );
  }

  /// `Nauru`
  String get country_name_nauru {
    return Intl.message(
      'Nauru',
      name: 'country_name_nauru',
      desc: '',
      args: [],
    );
  }

  /// `Nepal`
  String get country_name_nepal {
    return Intl.message(
      'Nepal',
      name: 'country_name_nepal',
      desc: '',
      args: [],
    );
  }

  /// `Netherlands`
  String get country_name_netherlands {
    return Intl.message(
      'Netherlands',
      name: 'country_name_netherlands',
      desc: '',
      args: [],
    );
  }

  /// `New Caledonia`
  String get country_name_newcaledonia {
    return Intl.message(
      'New Caledonia',
      name: 'country_name_newcaledonia',
      desc: '',
      args: [],
    );
  }

  /// `New Zealand`
  String get country_name_newzealand {
    return Intl.message(
      'New Zealand',
      name: 'country_name_newzealand',
      desc: '',
      args: [],
    );
  }

  /// `Nicaragua`
  String get country_name_nicaragua {
    return Intl.message(
      'Nicaragua',
      name: 'country_name_nicaragua',
      desc: '',
      args: [],
    );
  }

  /// `Niger`
  String get country_name_niger {
    return Intl.message(
      'Niger',
      name: 'country_name_niger',
      desc: '',
      args: [],
    );
  }

  /// `Nigeria`
  String get country_name_nigeria {
    return Intl.message(
      'Nigeria',
      name: 'country_name_nigeria',
      desc: '',
      args: [],
    );
  }

  /// `Niue`
  String get country_name_niue {
    return Intl.message('Niue', name: 'country_name_niue', desc: '', args: []);
  }

  /// `Norfolk Island`
  String get country_name_norfolkisland {
    return Intl.message(
      'Norfolk Island',
      name: 'country_name_norfolkisland',
      desc: '',
      args: [],
    );
  }

  /// `Northern Mariana Islands`
  String get country_name_northernmarianaislands {
    return Intl.message(
      'Northern Mariana Islands',
      name: 'country_name_northernmarianaislands',
      desc: '',
      args: [],
    );
  }

  /// `Norway`
  String get country_name_norway {
    return Intl.message(
      'Norway',
      name: 'country_name_norway',
      desc: '',
      args: [],
    );
  }

  /// `Oman`
  String get country_name_oman {
    return Intl.message('Oman', name: 'country_name_oman', desc: '', args: []);
  }

  /// `Pakistan`
  String get country_name_pakistan {
    return Intl.message(
      'Pakistan',
      name: 'country_name_pakistan',
      desc: '',
      args: [],
    );
  }

  /// `Palau`
  String get country_name_palau {
    return Intl.message(
      'Palau',
      name: 'country_name_palau',
      desc: '',
      args: [],
    );
  }

  /// `Palestine`
  String get country_name_palestine {
    return Intl.message(
      'Palestine',
      name: 'country_name_palestine',
      desc: '',
      args: [],
    );
  }

  /// `Panama`
  String get country_name_panama {
    return Intl.message(
      'Panama',
      name: 'country_name_panama',
      desc: '',
      args: [],
    );
  }

  /// `Papua New Guinea`
  String get country_name_papuanewguinea {
    return Intl.message(
      'Papua New Guinea',
      name: 'country_name_papuanewguinea',
      desc: '',
      args: [],
    );
  }

  /// `Paraguay`
  String get country_name_paraguay {
    return Intl.message(
      'Paraguay',
      name: 'country_name_paraguay',
      desc: '',
      args: [],
    );
  }

  /// `Peru`
  String get country_name_peru {
    return Intl.message('Peru', name: 'country_name_peru', desc: '', args: []);
  }

  /// `Philippines`
  String get country_name_philippines {
    return Intl.message(
      'Philippines',
      name: 'country_name_philippines',
      desc: '',
      args: [],
    );
  }

  /// `Pitcairn`
  String get country_name_pitcairn {
    return Intl.message(
      'Pitcairn',
      name: 'country_name_pitcairn',
      desc: '',
      args: [],
    );
  }

  /// `Poland`
  String get country_name_poland {
    return Intl.message(
      'Poland',
      name: 'country_name_poland',
      desc: '',
      args: [],
    );
  }

  /// `Portugal`
  String get country_name_portugal {
    return Intl.message(
      'Portugal',
      name: 'country_name_portugal',
      desc: '',
      args: [],
    );
  }

  /// `Puerto Rico`
  String get country_name_puertorico {
    return Intl.message(
      'Puerto Rico',
      name: 'country_name_puertorico',
      desc: '',
      args: [],
    );
  }

  /// `Qatar`
  String get country_name_qatar {
    return Intl.message(
      'Qatar',
      name: 'country_name_qatar',
      desc: '',
      args: [],
    );
  }

  /// `Reunion`
  String get country_name_reunion {
    return Intl.message(
      'Reunion',
      name: 'country_name_reunion',
      desc: '',
      args: [],
    );
  }

  /// `Romania`
  String get country_name_romania {
    return Intl.message(
      'Romania',
      name: 'country_name_romania',
      desc: '',
      args: [],
    );
  }

  /// `Russian Federation`
  String get country_name_russianfederation {
    return Intl.message(
      'Russian Federation',
      name: 'country_name_russianfederation',
      desc: '',
      args: [],
    );
  }

  /// `Rwanda`
  String get country_name_rwanda {
    return Intl.message(
      'Rwanda',
      name: 'country_name_rwanda',
      desc: '',
      args: [],
    );
  }

  /// `Saint Barthelemy`
  String get country_name_saintbarthelemy {
    return Intl.message(
      'Saint Barthelemy',
      name: 'country_name_saintbarthelemy',
      desc: '',
      args: [],
    );
  }

  /// `Saint Helena Ascension and Tristan Da Cunha`
  String get country_name_sainthelenaascensionandtristandacunha {
    return Intl.message(
      'Saint Helena Ascension and Tristan Da Cunha',
      name: 'country_name_sainthelenaascensionandtristandacunha',
      desc: '',
      args: [],
    );
  }

  /// `Saint Kitts and Nevis`
  String get country_name_saintkittsandnevis {
    return Intl.message(
      'Saint Kitts and Nevis',
      name: 'country_name_saintkittsandnevis',
      desc: '',
      args: [],
    );
  }

  /// `Saint Lucia`
  String get country_name_saintlucia {
    return Intl.message(
      'Saint Lucia',
      name: 'country_name_saintlucia',
      desc: '',
      args: [],
    );
  }

  /// `Saint Martin`
  String get country_name_saintmartin {
    return Intl.message(
      'Saint Martin',
      name: 'country_name_saintmartin',
      desc: '',
      args: [],
    );
  }

  /// `Saint Pierre and Miquelon`
  String get country_name_saintpierreandmiquelon {
    return Intl.message(
      'Saint Pierre and Miquelon',
      name: 'country_name_saintpierreandmiquelon',
      desc: '',
      args: [],
    );
  }

  /// `Saint Vincent and Grenadines`
  String get country_name_saintvincentandgrenadines {
    return Intl.message(
      'Saint Vincent and Grenadines',
      name: 'country_name_saintvincentandgrenadines',
      desc: '',
      args: [],
    );
  }

  /// `Samoa`
  String get country_name_samoa {
    return Intl.message(
      'Samoa',
      name: 'country_name_samoa',
      desc: '',
      args: [],
    );
  }

  /// `San Marino`
  String get country_name_sanmarino {
    return Intl.message(
      'San Marino',
      name: 'country_name_sanmarino',
      desc: '',
      args: [],
    );
  }

  /// `Sao Tome and Principe`
  String get country_name_saotomeandprincipe {
    return Intl.message(
      'Sao Tome and Principe',
      name: 'country_name_saotomeandprincipe',
      desc: '',
      args: [],
    );
  }

  /// `Saudi Arabia`
  String get country_name_saudiarabia {
    return Intl.message(
      'Saudi Arabia',
      name: 'country_name_saudiarabia',
      desc: '',
      args: [],
    );
  }

  /// `Senegal`
  String get country_name_senegal {
    return Intl.message(
      'Senegal',
      name: 'country_name_senegal',
      desc: '',
      args: [],
    );
  }

  /// `Serbia`
  String get country_name_serbia {
    return Intl.message(
      'Serbia',
      name: 'country_name_serbia',
      desc: '',
      args: [],
    );
  }

  /// `Seychelles`
  String get country_name_seychelles {
    return Intl.message(
      'Seychelles',
      name: 'country_name_seychelles',
      desc: '',
      args: [],
    );
  }

  /// `Sierra Leone`
  String get country_name_sierraleone {
    return Intl.message(
      'Sierra Leone',
      name: 'country_name_sierraleone',
      desc: '',
      args: [],
    );
  }

  /// `Singapore`
  String get country_name_singapore {
    return Intl.message(
      'Singapore',
      name: 'country_name_singapore',
      desc: '',
      args: [],
    );
  }

  /// `Sint Maarten`
  String get country_name_sintmaarten {
    return Intl.message(
      'Sint Maarten',
      name: 'country_name_sintmaarten',
      desc: '',
      args: [],
    );
  }

  /// `Slovakia`
  String get country_name_slovakia {
    return Intl.message(
      'Slovakia',
      name: 'country_name_slovakia',
      desc: '',
      args: [],
    );
  }

  /// `Slovenia`
  String get country_name_slovenia {
    return Intl.message(
      'Slovenia',
      name: 'country_name_slovenia',
      desc: '',
      args: [],
    );
  }

  /// `Solomon Islands`
  String get country_name_solomonislands {
    return Intl.message(
      'Solomon Islands',
      name: 'country_name_solomonislands',
      desc: '',
      args: [],
    );
  }

  /// `Somalia`
  String get country_name_somalia {
    return Intl.message(
      'Somalia',
      name: 'country_name_somalia',
      desc: '',
      args: [],
    );
  }

  /// `South Africa`
  String get country_name_southafrica {
    return Intl.message(
      'South Africa',
      name: 'country_name_southafrica',
      desc: '',
      args: [],
    );
  }

  /// `South Georgia and The South Sandwich Islands`
  String get country_name_southgeorgiaandthesouthsandwichislands {
    return Intl.message(
      'South Georgia and The South Sandwich Islands',
      name: 'country_name_southgeorgiaandthesouthsandwichislands',
      desc: '',
      args: [],
    );
  }

  /// `South Sudan`
  String get country_name_southsudan {
    return Intl.message(
      'South Sudan',
      name: 'country_name_southsudan',
      desc: '',
      args: [],
    );
  }

  /// `Spain`
  String get country_name_spain {
    return Intl.message(
      'Spain',
      name: 'country_name_spain',
      desc: '',
      args: [],
    );
  }

  /// `Sri Lanka`
  String get country_name_srilanka {
    return Intl.message(
      'Sri Lanka',
      name: 'country_name_srilanka',
      desc: '',
      args: [],
    );
  }

  /// `Sudan`
  String get country_name_sudan {
    return Intl.message(
      'Sudan',
      name: 'country_name_sudan',
      desc: '',
      args: [],
    );
  }

  /// `Suriname`
  String get country_name_suriname {
    return Intl.message(
      'Suriname',
      name: 'country_name_suriname',
      desc: '',
      args: [],
    );
  }

  /// `Svalbard and Jan Mayen`
  String get country_name_svalbardandjanmayen {
    return Intl.message(
      'Svalbard and Jan Mayen',
      name: 'country_name_svalbardandjanmayen',
      desc: '',
      args: [],
    );
  }

  /// `Eswatini`
  String get country_name_eswatini {
    return Intl.message(
      'Eswatini',
      name: 'country_name_eswatini',
      desc: '',
      args: [],
    );
  }

  /// `Sweden`
  String get country_name_sweden {
    return Intl.message(
      'Sweden',
      name: 'country_name_sweden',
      desc: '',
      args: [],
    );
  }

  /// `Switzerland`
  String get country_name_switzerland {
    return Intl.message(
      'Switzerland',
      name: 'country_name_switzerland',
      desc: '',
      args: [],
    );
  }

  /// `Syrian Arab Republic`
  String get country_name_syrianarabrepublic {
    return Intl.message(
      'Syrian Arab Republic',
      name: 'country_name_syrianarabrepublic',
      desc: '',
      args: [],
    );
  }

  /// `Taiwan`
  String get country_name_taiwan {
    return Intl.message(
      'Taiwan',
      name: 'country_name_taiwan',
      desc: '',
      args: [],
    );
  }

  /// `Tajikistan`
  String get country_name_tajikistan {
    return Intl.message(
      'Tajikistan',
      name: 'country_name_tajikistan',
      desc: '',
      args: [],
    );
  }

  /// `Tanzania`
  String get country_name_tanzania {
    return Intl.message(
      'Tanzania',
      name: 'country_name_tanzania',
      desc: '',
      args: [],
    );
  }

  /// `Thailand`
  String get country_name_thailand {
    return Intl.message(
      'Thailand',
      name: 'country_name_thailand',
      desc: '',
      args: [],
    );
  }

  /// `Timor Leste`
  String get country_name_timorleste {
    return Intl.message(
      'Timor Leste',
      name: 'country_name_timorleste',
      desc: '',
      args: [],
    );
  }

  /// `Togo`
  String get country_name_togo {
    return Intl.message('Togo', name: 'country_name_togo', desc: '', args: []);
  }

  /// `Tokelau`
  String get country_name_tokelau {
    return Intl.message(
      'Tokelau',
      name: 'country_name_tokelau',
      desc: '',
      args: [],
    );
  }

  /// `Tonga`
  String get country_name_tonga {
    return Intl.message(
      'Tonga',
      name: 'country_name_tonga',
      desc: '',
      args: [],
    );
  }

  /// `Trinidad and Tobago`
  String get country_name_trinidadandtobago {
    return Intl.message(
      'Trinidad and Tobago',
      name: 'country_name_trinidadandtobago',
      desc: '',
      args: [],
    );
  }

  /// `Tunisia`
  String get country_name_tunisia {
    return Intl.message(
      'Tunisia',
      name: 'country_name_tunisia',
      desc: '',
      args: [],
    );
  }

  /// `Turkey`
  String get country_name_turkey {
    return Intl.message(
      'Turkey',
      name: 'country_name_turkey',
      desc: '',
      args: [],
    );
  }

  /// `Turkmenistan`
  String get country_name_turkmenistan {
    return Intl.message(
      'Turkmenistan',
      name: 'country_name_turkmenistan',
      desc: '',
      args: [],
    );
  }

  /// `Turks and Caicos Islands`
  String get country_name_turksandcaicosislands {
    return Intl.message(
      'Turks and Caicos Islands',
      name: 'country_name_turksandcaicosislands',
      desc: '',
      args: [],
    );
  }

  /// `Tuvalu`
  String get country_name_tuvalu {
    return Intl.message(
      'Tuvalu',
      name: 'country_name_tuvalu',
      desc: '',
      args: [],
    );
  }

  /// `Uganda`
  String get country_name_uganda {
    return Intl.message(
      'Uganda',
      name: 'country_name_uganda',
      desc: '',
      args: [],
    );
  }

  /// `Ukraine`
  String get country_name_ukraine {
    return Intl.message(
      'Ukraine',
      name: 'country_name_ukraine',
      desc: '',
      args: [],
    );
  }

  /// `United Arab Emirates`
  String get country_name_unitedarabemirates {
    return Intl.message(
      'United Arab Emirates',
      name: 'country_name_unitedarabemirates',
      desc: '',
      args: [],
    );
  }

  /// `United Kingdom`
  String get country_name_unitedkingdom {
    return Intl.message(
      'United Kingdom',
      name: 'country_name_unitedkingdom',
      desc: '',
      args: [],
    );
  }

  /// `United States`
  String get country_name_unitedstates {
    return Intl.message(
      'United States',
      name: 'country_name_unitedstates',
      desc: '',
      args: [],
    );
  }

  /// `United States Outlying Islands`
  String get country_name_unitedstatesoutlyingislands {
    return Intl.message(
      'United States Outlying Islands',
      name: 'country_name_unitedstatesoutlyingislands',
      desc: '',
      args: [],
    );
  }

  /// `Uruguay`
  String get country_name_uruguay {
    return Intl.message(
      'Uruguay',
      name: 'country_name_uruguay',
      desc: '',
      args: [],
    );
  }

  /// `Uzbekistan`
  String get country_name_uzbekistan {
    return Intl.message(
      'Uzbekistan',
      name: 'country_name_uzbekistan',
      desc: '',
      args: [],
    );
  }

  /// `Vanuatu`
  String get country_name_vanuatu {
    return Intl.message(
      'Vanuatu',
      name: 'country_name_vanuatu',
      desc: '',
      args: [],
    );
  }

  /// `Venezuela`
  String get country_name_venezuela {
    return Intl.message(
      'Venezuela',
      name: 'country_name_venezuela',
      desc: '',
      args: [],
    );
  }

  /// `Vietnam`
  String get country_name_vietnam {
    return Intl.message(
      'Vietnam',
      name: 'country_name_vietnam',
      desc: '',
      args: [],
    );
  }

  /// `Virgin Islands British`
  String get country_name_virginislandsbritish {
    return Intl.message(
      'Virgin Islands British',
      name: 'country_name_virginislandsbritish',
      desc: '',
      args: [],
    );
  }

  /// `Virgin Islands US`
  String get country_name_virginislandsus {
    return Intl.message(
      'Virgin Islands US',
      name: 'country_name_virginislandsus',
      desc: '',
      args: [],
    );
  }

  /// `Wallis and Futuna`
  String get country_name_wallisandfutuna {
    return Intl.message(
      'Wallis and Futuna',
      name: 'country_name_wallisandfutuna',
      desc: '',
      args: [],
    );
  }

  /// `Western Sahara`
  String get country_name_westernsahara {
    return Intl.message(
      'Western Sahara',
      name: 'country_name_westernsahara',
      desc: '',
      args: [],
    );
  }

  /// `Yemen`
  String get country_name_yemen {
    return Intl.message(
      'Yemen',
      name: 'country_name_yemen',
      desc: '',
      args: [],
    );
  }

  /// `Zambia`
  String get country_name_zambia {
    return Intl.message(
      'Zambia',
      name: 'country_name_zambia',
      desc: '',
      args: [],
    );
  }

  /// `Zimbabwe`
  String get country_name_zimbabwe {
    return Intl.message(
      'Zimbabwe',
      name: 'country_name_zimbabwe',
      desc: '',
      args: [],
    );
  }

  /// `Supportive like a friend`
  String get compass_personality_support {
    return Intl.message(
      'Supportive like a friend',
      name: 'compass_personality_support',
      desc: '',
      args: [],
    );
  }

  /// `Calm like a monk`
  String get compass_personality_serenity {
    return Intl.message(
      'Calm like a monk',
      name: 'compass_personality_serenity',
      desc: '',
      args: [],
    );
  }

  /// `Clear like a teacher`
  String get compass_personality_clarity {
    return Intl.message(
      'Clear like a teacher',
      name: 'compass_personality_clarity',
      desc: '',
      args: [],
    );
  }

  /// `Wise like a mentor`
  String get compass_personality_wisdom {
    return Intl.message(
      'Wise like a mentor',
      name: 'compass_personality_wisdom',
      desc: '',
      args: [],
    );
  }

  /// `Caring like a big brother`
  String get compass_personality_care {
    return Intl.message(
      'Caring like a big brother',
      name: 'compass_personality_care',
      desc: '',
      args: [],
    );
  }

  /// `Value is too long.`
  String
  get generic_optional_length_restricted_field_validation_value_is_too_long {
    return Intl.message(
      'Value is too long.',
      name:
          'generic_optional_length_restricted_field_validation_value_is_too_long',
      desc: '',
      args: [],
    );
  }

  /// `Value is too long.`
  String
  get generic_required_length_restricted_field_validation_value_is_too_long {
    return Intl.message(
      'Value is too long.',
      name:
          'generic_required_length_restricted_field_validation_value_is_too_long',
      desc: '',
      args: [],
    );
  }

  /// `Calm and Reflective`
  String get mood_calm {
    return Intl.message(
      'Calm and Reflective',
      name: 'mood_calm',
      desc: '',
      args: [],
    );
  }

  /// `Motivated`
  String get mood_motivated {
    return Intl.message(
      'Motivated',
      name: 'mood_motivated',
      desc: '',
      args: [],
    );
  }

  /// `Overwhelmed`
  String get mood_overwhelmed {
    return Intl.message(
      'Overwhelmed',
      name: 'mood_overwhelmed',
      desc: '',
      args: [],
    );
  }

  /// `Uncertain`
  String get mood_uncertain {
    return Intl.message(
      'Uncertain',
      name: 'mood_uncertain',
      desc: '',
      args: [],
    );
  }

  /// `Decennial`
  String get duration_decennial {
    return Intl.message(
      'Decennial',
      name: 'duration_decennial',
      desc: '',
      args: [],
    );
  }

  /// `Quadrennial`
  String get duration_quadrennial {
    return Intl.message(
      'Quadrennial',
      name: 'duration_quadrennial',
      desc: '',
      args: [],
    );
  }

  /// `Yearly`
  String get duration_annual {
    return Intl.message('Yearly', name: 'duration_annual', desc: '', args: []);
  }

  /// `Bimonthly`
  String get duration_bimonthly {
    return Intl.message(
      'Bimonthly',
      name: 'duration_bimonthly',
      desc: '',
      args: [],
    );
  }

  /// `Semimonthly`
  String get duration_semimonthly {
    return Intl.message(
      'Semimonthly',
      name: 'duration_semimonthly',
      desc: '',
      args: [],
    );
  }

  /// `Semiweekly`
  String get duration_semiweekly {
    return Intl.message(
      'Semiweekly',
      name: 'duration_semiweekly',
      desc: '',
      args: [],
    );
  }

  /// `Daily`
  String get duration_daily {
    return Intl.message('Daily', name: 'duration_daily', desc: '', args: []);
  }

  /// `Biweekly`
  String get duration_biweekly {
    return Intl.message(
      'Biweekly',
      name: 'duration_biweekly',
      desc: '',
      args: [],
    );
  }

  /// `Semiannual`
  String get duration_semiannual {
    return Intl.message(
      'Semiannual',
      name: 'duration_semiannual',
      desc: '',
      args: [],
    );
  }

  /// `Biennial`
  String get duration_biennial {
    return Intl.message(
      'Biennial',
      name: 'duration_biennial',
      desc: '',
      args: [],
    );
  }

  /// `Triennial`
  String get duration_triennial {
    return Intl.message(
      'Triennial',
      name: 'duration_triennial',
      desc: '',
      args: [],
    );
  }

  /// `Three times a week`
  String get duration_three_times_a_week {
    return Intl.message(
      'Three times a week',
      name: 'duration_three_times_a_week',
      desc: '',
      args: [],
    );
  }

  /// `Three times a month`
  String get duration_three_times_a_month {
    return Intl.message(
      'Three times a month',
      name: 'duration_three_times_a_month',
      desc: '',
      args: [],
    );
  }

  /// `Continuously updated`
  String get duration_continuously_updated {
    return Intl.message(
      'Continuously updated',
      name: 'duration_continuously_updated',
      desc: '',
      args: [],
    );
  }

  /// `Monthly`
  String get duration_monthly {
    return Intl.message(
      'Monthly',
      name: 'duration_monthly',
      desc: '',
      args: [],
    );
  }

  /// `Quarterly`
  String get duration_quarterly {
    return Intl.message(
      'Quarterly',
      name: 'duration_quarterly',
      desc: '',
      args: [],
    );
  }

  /// `Three times a year`
  String get duration_three_times_a_year {
    return Intl.message(
      'Three times a year',
      name: 'duration_three_times_a_year',
      desc: '',
      args: [],
    );
  }

  /// `Weekly`
  String get duration_weekly {
    return Intl.message('Weekly', name: 'duration_weekly', desc: '', args: []);
  }

  /// `Hourly`
  String get duration_hourly {
    return Intl.message('Hourly', name: 'duration_hourly', desc: '', args: []);
  }

  /// `Half weekly`
  String get duration_half_weekly {
    return Intl.message(
      'Half weekly',
      name: 'duration_half_weekly',
      desc: '',
      args: [],
    );
  }

  /// `{count, plural, one{year} other{{count} years}}`
  String duration_short_year(num count) {
    return Intl.plural(
      count,
      one: 'year',
      other: '$count years',
      name: 'duration_short_year',
      desc: '',
      args: [count],
    );
  }

  /// `{count, plural, one{month} other{{count} months}}`
  String duration_short_month(num count) {
    return Intl.plural(
      count,
      one: 'month',
      other: '$count months',
      name: 'duration_short_month',
      desc: '',
      args: [count],
    );
  }

  /// `{count, plural, one{week} other{{count} weeks}}`
  String duration_short_week(num count) {
    return Intl.plural(
      count,
      one: 'week',
      other: '$count weeks',
      name: 'duration_short_week',
      desc: '',
      args: [count],
    );
  }

  /// `{count, plural, one{day} other{{count} days}}`
  String duration_short_day(num count) {
    return Intl.plural(
      count,
      one: 'day',
      other: '$count days',
      name: 'duration_short_day',
      desc: '',
      args: [count],
    );
  }

  /// `{count, plural, one{hour} other{{count} hours}}`
  String duration_short_hour(num count) {
    return Intl.plural(
      count,
      one: 'hour',
      other: '$count hours',
      name: 'duration_short_hour',
      desc: '',
      args: [count],
    );
  }

  /// `{count, plural, one{minute} other{{count} minutes}}`
  String duration_short_minute(num count) {
    return Intl.plural(
      count,
      one: 'minute',
      other: '$count minutes',
      name: 'duration_short_minute',
      desc: '',
      args: [count],
    );
  }

  /// `{count, plural, one{second} other{{count} seconds}}`
  String duration_short_second(num count) {
    return Intl.plural(
      count,
      one: 'second',
      other: '$count seconds',
      name: 'duration_short_second',
      desc: '',
      args: [count],
    );
  }

  /// `We couldn't verify your session, so you've been logged out. Please sign in to continue.`
  String get forced_logout_message {
    return Intl.message(
      'We couldn\'t verify your session, so you\'ve been logged out. Please sign in to continue.',
      name: 'forced_logout_message',
      desc: '',
      args: [],
    );
  }
}

class AppLocalizationDelegate extends LocalizationsDelegate<CoreStrings> {
  const AppLocalizationDelegate();

  List<Locale> get supportedLocales {
    return const <Locale>[
      Locale.fromSubtags(languageCode: 'en'),
      Locale.fromSubtags(languageCode: 'id'),
      Locale.fromSubtags(languageCode: 'th'),
    ];
  }

  @override
  bool isSupported(Locale locale) => _isSupported(locale);
  @override
  Future<CoreStrings> load(Locale locale) => CoreStrings.load(locale);
  @override
  bool shouldReload(AppLocalizationDelegate old) => false;

  bool _isSupported(Locale locale) {
    for (var supportedLocale in supportedLocales) {
      if (supportedLocale.languageCode == locale.languageCode) {
        return true;
      }
    }
    return false;
  }
}
