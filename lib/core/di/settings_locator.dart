import 'package:shared_preferences/shared_preferences.dart';

import '../../features/settings/data/repositories/settings_repository.dart';
import '../../features/settings/presentation/cubit/settings_cubit.dart';
import 'core_locator.dart';

void setupSettingsLocator() {
  if (!getIt.isRegistered<SettingsRepository>()) {
    getIt.registerLazySingleton<SettingsRepository>(
      () => SettingsRepository(getIt<SharedPreferences>()),
    );
  }

  if (!getIt.isRegistered<SettingsCubit>()) {
    getIt.registerLazySingleton<SettingsCubit>(
      () => SettingsCubit(getIt<SettingsRepository>()),
    );
  }
}
