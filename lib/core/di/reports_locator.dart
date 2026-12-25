import 'package:get_it/get_it.dart';

import '../../features/reports/data/datasources/reports_remote_data_source.dart';
import '../../features/reports/data/repositories/reports_repository_impl.dart';
import '../../features/reports/domain/repositories/i_reports_repository.dart';
import '../../features/reports/domain/usecases/submit_report_usecase.dart';
import '../../features/reports/presentation/cubit/report_cubit.dart';

final getIt = GetIt.instance;

void setupReportsLocator() {
  getIt.registerLazySingleton<IReportsRemoteDataSource>(
    () => ReportsRemoteDataSourceImpl(),
  );

  getIt.registerLazySingleton<IReportsRepository>(
    () => ReportsRepositoryImpl(getIt<IReportsRemoteDataSource>()),
  );

  getIt.registerLazySingleton<SubmitReportUseCase>(
    () => SubmitReportUseCase(getIt<IReportsRepository>()),
  );

  getIt.registerLazySingleton<ReportCubit>(
    () => ReportCubit(getIt<SubmitReportUseCase>()),
  );
}
