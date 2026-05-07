import 'package:flutter/material.dart';
import 'package:flutter_practice/src/modules/login/presentation/view/login_page.dart';

import 'package:flutter_practice/main.dart';
import 'package:flutter_practice/src/core/services/routing_service/app_routes.dart';
import 'package:flutter_practice/src/modules/login/presentation/view/home_page.dart';
import 'package:go_router/go_router.dart';
// This is also known as declerative routing
class AppRouterGo {
  static BuildContext get context =>
      appRouter.routerDelegate.navigatorKey.currentContext!;

  static final appRouter = GoRouter(
    
    routes: [
      GoRoute(
        path: loginScreen,
        builder: (context, state) {
          return const LoginPage();
          //return const SubmitExpenseScreen();
        },
      ),
    //   GoRoute(
    //     path: dashboardScreen,
    //     builder: (context, state) {
    //       return const DashboardScreen();
    //     },
    //   ),
      GoRoute(
        path: homeScreen,
        builder: (context, state) {
          return const HomePage();
        },
      ),
    //   GoRoute(
    //     path: attendantScreen,
    //     builder: (context, state) {
    //       return const AttendantScreen();
    //     },
    //   ),
    //   GoRoute(
    //     path: displayScreen,
    //     builder: (context, state) {
    //       return const DisplayScreen();
    //     },
    //   ),
    //   GoRoute(
    //     path: cameraPreviewScreen,
    //     builder: (context, state) {
    //       return const CameraPreviewScreen();
    //     },
    //   ),
    //   GoRoute(
    //     path: mapScreen,
    //     builder: (context, state) {
    //       return const MapScreen();
    //     },
    //   ),
    //   GoRoute(
    //     path: tasksScreen,
    //     builder: (context, state) {
    //       return const TasksScreen();
    //     },
    //   ),
    //   GoRoute(
    //     path: createtasksScreen,
    //     builder: (context, state) {
    //       return const CreateTask();
    //     },
    //   ),
    //   GoRoute(
    //     path: burnOutstatScreen,
    //     builder: (context, state) {
    //       return const BurnOutStatScreen();
    //     },
    //   ),
    //   GoRoute(
    //     path: taskdetailScreen,
    //     builder: (context, state) {
    //       return const TaskDetailScreen();
    //     },
    //   ),
    //   GoRoute(
    //     path: expenseScreen,
    //     builder: (context, state) {
    //       return const ExpenseScreen();
    //     },
    //   ),
    //   GoRoute(
    //     path: leaveScreen,
    //     builder: (context, state) {
    //       return const LeaveScreen();
    //     },
    //   ),
    //   GoRoute(
    //     path: submitLeaveScreen,
    //     builder: (context, state) {
    //       return const SubmitLeaveScreen();
    //     },
    //   ),
    //   GoRoute(
    //     path: submitExpenseScreen,
    //     builder: (context, state) {
    //       return const SubmitExpenseScreen();
    //     },
    //   ),
    //   GoRoute(
    //     path: myprofilepage,
    //     builder: (context, state) {
    //       return const MyProfilePage();
    //     },
    //   ),
    //   GoRoute(
    //     path: personaldata,
    //     builder: (context, state) {
    //       return const PersonalData();
    //     },
    //   ),
    //   GoRoute(
    //     path: changepasswordscreen,
    //     builder: (context, state) {
    //       return const ChangePasswordScreen();
    //     },
    //   ),
    //   GoRoute(
    //     path: payrollscreen,
    //     builder: (context, state) {
    //       return const PayrollAndTax();
    //     },
    //   ),
    //   GoRoute(
    //     path: payrolldetailsscreen,
    //     builder: (context, state) {
    //       return const PayrollDetails();
    //     },
    //   ),
    //   GoRoute(
    //     path: notificationscreen,
    //     builder: (context, state) {
    //       return const NotificationScreen();
    //     },
    //   ),
    //   GoRoute(
    //     path: messagesscreen,
    //     builder: (context, state) {
    //       return const MessagesScreen();
    //     },
    //   ),
    //   GoRoute(
    //     path: messagedetailScreen,
    //     builder: (context, state) {
    //       return const MessageDetailScreen();
    //     },
    //   ),
    //   // GoRoute(
    //   //   path: officeassetsscreen,
    //   //   builder: (context, state) {
    //   //     return const OfficeAssets();
    //   //   },
    //   // )
    //   GoRoute(
    //     path: officeassetsscreen,
    //     builder: (context, state) {
    //       return const OfficeAssets();
    //     },
    //   )
    ],
  );

  static void back() {
    if (context.canPop()) {
      context.pop();
    }
  }

  static push(
    location, {
    Map<String, dynamic>? extra,
    Future<void> Function()? onThen,
  }) {
    context.push(location, extra: extra).then(
      (value) {
        onThen?.call();
      },
    );
  }

  static pushRemoveUntil(location) {
    context.go(location);
  }

  static pushReplacement(location) {
    context.replace(location);
  }
}
