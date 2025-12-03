import 'package:blitz/features/chat/pages/chat_place_page.dart';
import 'package:blitz/features/home/pages/home_page.dart';
import 'package:blitz/features/library/pages/book/books_page.dart';
import 'package:blitz/features/library/pages/podkast/podkasts_page.dart';
import 'package:blitz/features/library/pages/video/videos_page.dart';
import 'package:blitz/features/onboarding/pages/onboarding_page.dart';
import 'package:blitz/features/pin_put_log_in/pages/pin_put_log_in.dart';
import 'package:blitz/features/register/pages/register_page.dart';
import 'package:blitz/features/translation/pages/delete_word.dart';
import 'package:blitz/features/translation/pages/translation_page.dart';
import 'package:blitz/router/routes_name.dart';
import 'package:flutter/cupertino.dart';

import '../features/log_in/pages/online_ofline_student.dart';
import '../features/splash/pages/splash_page.dart';
import '../features/translation/pages/history_translation.dart';

Widget appRoutes(RouteSettings settings) {
  switch (settings.name) {
    case RoutesName.splashPage:
      {
        return SplashPage();
      }

    case RoutesName.onboardingPage:
      {
        return OnboardingPage();
      }
    case RoutesName.onlineOfflineStudent:
      {
        return LogInPage();
      }
    case RoutesName.pinPutLogIn:
      {
        return PinPutLogIn();
      }
    case RoutesName.homePage:
      {
        return HomePage();
      }
    case RoutesName.registerPage:
      {
        return RegisterPage();
      }

    case RoutesName.translationPage:
      {
        return TranslationPage();
      }

    case RoutesName.historyTranslationPage:
      {
        return HistoryTranslation();
      }
    case RoutesName.deleteWord:
      {
        return DeleteWord();
      }

    case RoutesName.booksPage:
      {
        return BooksPage();
      }

    case RoutesName.podkastsPage:
      {
        return PodkastsPage();
      }
    case RoutesName.chatPlacePage:
      {
        final String helperRole = settings.arguments as String;
        return ChatPlacePage(helperRole: helperRole);
      }

    case RoutesName.videosPage:
      {
        return VideosPage();
      }

    // case RoutesName.animalCategory:
    //   {
    //     final CategoryData categoryData = settings.arguments as CategoryData;
    //     return AnimalCategory(categoryData: categoryData);
    //   }
    default:
      {
        return Placeholder();
      }
  }
}
