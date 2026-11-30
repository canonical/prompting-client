// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Macedonian (`mk`).
class AppLocalizationsMk extends AppLocalizations {
  AppLocalizationsMk([String locale = 'mk']) : super(locale);

  @override
  String get securityCenterInfo =>
      'Овие дозволи секогаш можете да ги промените во <Центарот за безбедност>';

  @override
  String promptAccessMoreOptionsTitle(String snap) {
    return 'Постави пристап за $snap до:';
  }

  @override
  String promptAccessTitle(String snap, String permission) {
    return 'Дај му на $snap пристап за $permission до:';
  }

  @override
  String get promptActionOptionAllow => 'Дозволи';

  @override
  String get promptActionOptionAllowAlways => 'Дозволи секогаш';

  @override
  String get promptActionOptionAllowOnce => 'Дозволи еднаш';

  @override
  String get promptActionOptionDeny => 'Одбиј';

  @override
  String get promptActionOptionDenyOnce => 'Одбиј еднаш';

  @override
  String get promptActionOptionDenyAlways => 'Одбиј секогаш';

  @override
  String get promptActionOptionDenyUntilLogout => 'Одбиј до одјавување';

  @override
  String get promptActionOptionAllowUntilLogout => 'Дозволи до одјавување';

  @override
  String get promptActionTitle => 'Дејство';

  @override
  String get promptLifespanOptionForever => 'Секогаш';

  @override
  String get promptLifespanOptionSession => 'До одјавување';

  @override
  String get promptLifespanOptionSingle => 'Еднаш';

  @override
  String get promptLifespanTitle => 'Траење';

  @override
  String get promptSaveAndContinue => 'Зачувај и продолжи';

  @override
  String get promptTitle => 'Безбедносно известување';

  @override
  String get homePatternInfo => '<Дознај повеќе за шаблоните за патеки>';

  @override
  String get homePatternTypeCustomPath => 'Сопствен шаблон за патека';

  @override
  String get homeCustomPathSaveButton => 'Зачувај сопствена патека';

  @override
  String get homeCustomPathMustStartWithSlash =>
      'Шаблонот за патека мора да почнува со /';

  @override
  String get homeCustomPathWildcardStarDescription =>
      'Се совпаѓа со која било низа знаци освен /';

  @override
  String get homeCustomPathWildcardQuestionDescription =>
      'Се совпаѓа со еден знак';

  @override
  String get homeCustomPathWildcardDoubleStarDescription =>
      'Се совпаѓа со нула или повеќе папки и датотеки рекурзивно';

  @override
  String get homeCustomPathWildcardCurlyDescription =>
      'Се совпаѓа или со x или со y';

  @override
  String get homeCustomPathWildcardBackslashDescription =>
      'Им го одзема посебното значење на знаците за да се третираат буквално';

  @override
  String get homePatternTypeRequestedDirectory => 'Само бараната папка';

  @override
  String get homePatternTypeRequestedFile => 'Само бараната датотека';

  @override
  String homePatternTypeTopLevelDirectory(String topLevelDir) {
    return 'Сè во папката $topLevelDir';
  }

  @override
  String get homePatternTypeRequestedDirectoryContents => 'Сè во папката';

  @override
  String get homePatternTypeContainingDirectory => 'Сè во папката';

  @override
  String get homePatternTypeHomeDirectory => 'Сè во домашната папка';

  @override
  String homePatternTypeMatchingFileExtension(String fileExtension) {
    return 'Сите датотеки $fileExtension';
  }

  @override
  String homePromptDefaultBody(String snap, String permissions, String path) {
    return '$snap бара пристап за $permissions до $path';
  }

  @override
  String homePromptTopLevelDirBody(
      String snap, String permissions, String foldername) {
    return '$snap бара пристап за $permissions до папката $foldername.';
  }

  @override
  String homePromptTopLevelDirFileBody(
      String snap, String permissions, String filename, String foldername) {
    return '$snap бара пристап за $permissions до $filename во папката $foldername.';
  }

  @override
  String homePromptHomeDirBody(String snap, String permissions) {
    return '$snap бара пристап за $permissions до вашата домашна папка.';
  }

  @override
  String homePromptHomeDirFileBody(
      String snap, String permissions, String filename) {
    return '$snap бара пристап за $permissions до $filename во вашата домашна папка.';
  }

  @override
  String get homePromptMetaDataTitle => 'За оваа апликација';

  @override
  String homePromptMetaDataPublishedBy(String publisher) {
    return 'Издавач: $publisher';
  }

  @override
  String get homePromptMetaDataVerifiedAccountPrefix => 'Овој издавач има ';

  @override
  String get homePromptMetaDataVerifiedAccountLink => 'потврдена сметка';

  @override
  String get homePromptMetaDataVerifiedAccountSuffix => '.';

  @override
  String homePromptMetaDataLastUpdated(String date) {
    return 'Последно ажурирање: $date';
  }

  @override
  String get homePromptMoreOptionsLabel => 'Повеќе опции...';

  @override
  String get homePromptMoreOptionsTileLabel => 'Повеќе опции';

  @override
  String get homePromptMetaDataAppCenterLink =>
      'Посети ја страницата во Центарот за апликации';

  @override
  String get homePromptMetaDataAppCenterButton =>
      'Отвори во Центарот за апликации';

  @override
  String homePromptSuggestedPermission(String permission) {
    return 'Дај и пристап за $permission';
  }

  @override
  String get homePromptPermissionsTitle => 'Дозволи';

  @override
  String get homePromptPermissionsRead => 'Читање';

  @override
  String get homePromptPermissionsReadOnly => 'Само читање';

  @override
  String get homePromptPermissionsWrite => 'Запишување';

  @override
  String get homePromptPermissionsWriteOnly => 'Само запишување';

  @override
  String get homePromptPermissionsExecute => 'Извршување';

  @override
  String get homePromptPermissionsExecuteOnly => 'Само извршување';

  @override
  String get homePromptErrorUnknownTitle => 'Нешто тргна наопаку';

  @override
  String cameraPromptBody(String snapName) {
    return 'Да му се дозволи на $snapName да ги користи вашите камери?';
  }

  @override
  String microphonePromptBody(String snapName) {
    return 'Да му се дозволи на $snapName да ги користи вашите микрофони?';
  }

  @override
  String homePromptTitleQuestion(String snapName, String permissions) {
    return 'Да му се даде на $snapName пристап за $permissions до датотеките?';
  }
}
