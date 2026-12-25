import 'package:dartz/dartz.dart';

import '../../../../core/errors/failure_mapper.dart';
import '../../../../core/errors/failures.dart';
import '../../domain/entities/content_report.dart';
import '../../domain/repositories/i_reports_repository.dart';
import '../datasources/reports_remote_data_source.dart';

class ReportsRepositoryImpl implements IReportsRepository {
  ReportsRepositoryImpl(this._remoteDataSource);

  final IReportsRemoteDataSource _remoteDataSource;

  @override
  Future<Either<Failure, void>> submitReport(ContentReport report) async {
    try {
      await _remoteDataSource.submitReport(report);
      return const Right(null);
    } catch (error) {
      return Left(mapError(error));
    }
  }
}
