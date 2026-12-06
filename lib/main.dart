import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_ai_app/core/l10n/current_l10n.dart';
import 'package:flutter_ai_app/core/constants/app_routes.dart';
import 'package:flutter_ai_app/core/di/auth_locator.dart';
import 'package:flutter_ai_app/core/di/settings_locator.dart';
import 'package:flutter_ai_app/core/services/bloc_observer.dart';
import 'package:flutter_ai_app/core/services/routing_service.dart';
import 'package:flutter_ai_app/core/theme/app_theme.dart';
import 'package:flutter_ai_app/core/utils/service_locator.dart';
import 'package:flutter_ai_app/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:flutter_ai_app/features/settings/presentation/cubit/settings_cubit.dart';
import 'package:flutter_ai_app/l10n/gen/app_localizations.dart';
import 'package:flutter_ai_app/firebase_options.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  if (kDebugMode) {
    Bloc.observer = const AppBlocObserver();
  }

  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  await initServiceLocator();

  setupSettingsLocator();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final routingService = getIt<RoutingService>();

    return BlocProvider<AuthCubit>(
      create: (context) => getIt<AuthCubit>(),
      child: BlocProvider<SettingsCubit>(
        create: (context) => getIt<SettingsCubit>(),
        child: BlocBuilder<SettingsCubit, SettingsState>(
          builder:
              (context, settings) => MaterialApp(
                onGenerateTitle:
                    (context) => AppLocalizations.of(context).appName,
                debugShowCheckedModeBanner: false,
                theme: AppTheme.light(),
                darkTheme: AppTheme.dark(),
                themeMode: settings.themeMode,
                locale: settings.locale,
                localizationsDelegates: AppLocalizations.localizationsDelegates,
                supportedLocales: AppLocalizations.supportedLocales,
                initialRoute: AppRoutes.initial,
                onGenerateRoute: routingService.generateRoute,

                scrollBehavior: const MaterialScrollBehavior().copyWith(
                  dragDevices: {
                    PointerDeviceKind.touch,
                    PointerDeviceKind.mouse,
                    PointerDeviceKind.trackpad,
                    PointerDeviceKind.stylus,
                  },
                ),
                builder: (context, child) {
                  CurrentL10n.update(Localizations.localeOf(context));
                  return MediaQuery.withClampedTextScaling(
                    maxScaleFactor: 1.4,
                    child: child!,
                  );
                },
              ),
        ),
      ),
    );
  }
}
