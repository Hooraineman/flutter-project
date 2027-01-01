import 'package:flutter/foundation.dart';
import 'package:stitchflow/core/usecase/usecase.dart';
import 'package:stitchflow/features/home/domain/entities/dashboard_summary.dart';
import 'package:stitchflow/features/home/domain/usecases/get_dashboard_summary.dart';

class DashboardController extends ChangeNotifier {
  final GetDashboardSummary _get;
  DashboardController(this._get);

  DashboardSummary summary = const DashboardSummary();

  Future<void> load() async {
    summary = await _get(const NoParams());
    notifyListeners();
  }
}
