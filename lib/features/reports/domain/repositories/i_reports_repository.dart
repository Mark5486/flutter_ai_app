import 'package:dartz/dartz.dart';

import '../../../../core/errors/failures.dart';
import '../entities/content_report.dart';

abstract class IReportsRepository {
  Future<Either<Failure, void>> submitReport(ContentReport report);
}
