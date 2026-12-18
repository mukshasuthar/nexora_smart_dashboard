import 'package:nexora_smart_dashboard/data/datasources/mock_dashboard_datasource.dart';
import 'package:nexora_smart_dashboard/data/models/dashboard_model.dart';

class DashboardRepository {
  final MockDashboardDatasource _datasource = MockDashboardDatasource();

  DashboardModel fetchDashboard() {
    return _datasource.getDashboardData();
  }
}
