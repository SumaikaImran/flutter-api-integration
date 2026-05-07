import 'package:flutter_dotenv/flutter_dotenv.dart';

class ApiRoutes {
  ///
  /// Serving url
  ///
  // static String get authUrl => dotenv.get('AUTH_URL');
  static String get baseUrl => dotenv.get('BASE_URL');

  ///
  static const String upload = 'uploads';
  static const String signIn = 'login';
  static const String signUp = 'signup';
  static const String logout = 'logout/';
  static const String clockIn = 'set-clocking';
  static const String clockInStatus = 'check-status';
  static const String attendanceSummary = 'get-attendance-summary';
  static const String clockOut = 'set-clocking';
  static const String applyleave = 'apply-leave';
  static const String leavesummary = 'get-leaves-summary';
  static const String createExpense = 'create-expense';
  static const String getExpense = 'get-expense';
  static const String typesExpense = 'types-expense';
  static const String createTask = 'create-task';
  static const String myTasks = 'my-tasks';
  static const String getEmployee = 'get-employee';
  static const String forgotPassword = 'forgot-password';
  static const String validateOtp = 'forgot-password/validate-code';
  static const String resendOtp = 'verification-code';
  static const String resetPassword = 'forgot-password/change-password';
  static const String getOrder = 'orders/';
  static const String createOrder = 'orders';
  static const String getAllOrders = 'orders';
  static const String updateOrder = 'orders/';
  static const String deleteOrder = 'orders/';
  static const String getAllProducts = 'product';
  static const String getProduct = 'product/';
  static const String getTeams = 'team';
  static const String getAllCustomer = 'customer';
  static const String getAllSurvey = 'survey/mobile-view';
  static const String getSurveyById = 'survey/';
  static const String submitResonse = 'survey/response';
  static const String user = 'admin/user/';
  static const String allUser = 'admin/users';
  static const String updatePassword = 'user/password/update';
  static const String complaintStats = 'complaint/stats?aggregate=true';
  static const String getAllComplaints = 'complaint';
  static const String getComplaintById = 'complaint/';
  static const String createComplaint = 'complaint';
  static const String marketing = 'marketing';
  static const String notifications = 'notifications';
  static const String stats = 'orders/stats';
  static const String stock = '/GetOnHandStock';
  static const String stockBreakdown = '/GetOnHandStockBreakup';
  static const String getAllStokeTake = 'stock-take';
  static const String submitStockTakeCount = 'stock-take/count/';
  static const String meetingScheduler = 'meeting-scheduler';
  static const String deleteMeeting = 'meeting-scheduler/';
  static const String uploadFile = 'upload';
  static const String createPosSurvey = 'survey/pos-survey';
  static const String deleteFile = 'upload/';
  static const String uploadImage = "uploads";

  static Object? getAttendanceSummary;
}
