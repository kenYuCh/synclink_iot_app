import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:synclinkiotapp_client/synclinkiotapp_client.dart';
import 'package:synclinkiotapp_flutter/features/auth/auth_provider.dart';
import 'package:synclinkiotapp_flutter/features/dashboard/gemini/ai_page.dart';
import 'package:synclinkiotapp_flutter/main.dart';
import 'package:synclinkiotapp_flutter/common/models/transmit_data_model.dart';
import 'package:synclinkiotapp_flutter/features/activity_page.dart';
import 'package:synclinkiotapp_flutter/features/auth_page.dart';
import 'package:synclinkiotapp_flutter/common/nav/widget_bottom_nav_bar.dart';
import 'package:synclinkiotapp_flutter/components/app_edit_text_field_page.dart';
import 'package:synclinkiotapp_flutter/features/dashboard/devcie_sense_detail_page.dart';
import 'package:synclinkiotapp_flutter/features/device_page.dart';
import 'package:synclinkiotapp_flutter/features/dashboard_page.dart';
import 'package:synclinkiotapp_flutter/features/rule/add_rule_page.dart';
import 'package:synclinkiotapp_flutter/features/rule/schedule/schedule_timer_edit_page.dart';
import 'package:synclinkiotapp_flutter/features/rule/rule_page.dart';
import 'package:synclinkiotapp_flutter/features/rule/schedule/schedule_page.dart';
import 'package:synclinkiotapp_flutter/features/rule/sensor_trigger/sensor_trigger_page.dart';
import 'package:synclinkiotapp_flutter/features/rule/task/task_page.dart';
import 'package:synclinkiotapp_flutter/features/rule/timer/timer_page.dart';
import 'package:synclinkiotapp_flutter/features/setting/reset_password/reset_pwd_page.dart';
import 'package:synclinkiotapp_flutter/features/setting/profile/profile_page.dart';
import 'package:synclinkiotapp_flutter/features/setting_page.dart';
import 'package:synclinkiotapp_flutter/features/setting/subcription/subscription_page.dart';
import 'package:synclinkiotapp_flutter/features/setting/theme/theme_page.dart';
import 'package:synclinkiotapp_flutter/features/device_register/device_register_page.dart';

class AppRoutes {
  static const root = '/';
  static const dataMetricDetail = '/data-metric-detail';
  static const login = '/login';
  static const deviceRegister = '/device-register';
  static const device = '/device';
  static const aiPage = '/ai-page';

  // Rule
  static const rule = '/rule';
  static const addRule = '/add-rule';
  static const ruleSensorTrigger = 'rule-sensor-trigger';
  static const ruleTimer = 'rule-timer';
  static const ruleSchedules = 'rule-schedules';
  static const ruleManualTask = 'rule-manual-task';
  //

  static const activity = '/activity';

  // Setting
  static const setting = '/setting';
  static const profile = 'profile';
  static const subscription = 'subscription';
  static const resetPassword = 'reset-password';
  static const theme = 'theme';
  // Device
  // static const deviceDetail = '/device/:sn';
  // static const deviceMetrics = '/device/:sn/metrics/:key';
  // static const deviceMetricsDetail = '/device/:sn/metrics/:key';

  static const textFieldEdit = '/textfield-edit';
  static const scheduleTimerEdit = '/schedule-timer-edit';
  // static const bottomSheetEdit = '/bottomsheet-edit';
  // static const selectionEdit = '/selection-edit';
  // static const ruleSubPageThreshold = '/rule-threshold';
}

final routerProvider = Provider<GoRouter>((ref) {
  // 監聽登入狀態
  final isSignedIn = ref.watch(authProvider);
  // final isSignedIn = true;
  final rootNavigatorKey = GlobalKey<NavigatorState>(); // 用於全域跳轉（如 Login）
  //
  return GoRouter(
    navigatorKey: rootNavigatorKey,
    initialLocation: AppRoutes.root,
    // 當狀態改變時，redirect 就會重新執行
    redirect: (context, state) {
      final isLoggingIn = state.matchedLocation == AppRoutes.login;
      // 邏輯：沒登入就踢回登入頁
      if (!isSignedIn && !isLoggingIn) return AppRoutes.login;
      // 邏輯：已登入就不准再去登入頁
      if (isSignedIn && isLoggingIn) return AppRoutes.root;
      return null;
    },
    // errorBuilder: (context, state) => const HomePage(), // TODO: 錯誤頁面
    routes: [
      GoRoute(
        path: AppRoutes.login,
        name: AppRoutes.login,
        builder: (context, state) => SignInPage(client: client),
      ),
      //
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) {
          return AppBottomNavBar(navigationShell: navigationShell);
        },
        branches: [
          StatefulShellBranch(routes: [
            GoRoute(
                path: AppRoutes.root,
                name: AppRoutes.root,
                builder: (context, state) => const DashboardPage(),
                routes: [
                  GoRoute(
                    path: AppRoutes.dataMetricDetail,
                    name: AppRoutes.dataMetricDetail,
                    builder: (context, state) {
                      final transmitArgs = state.extra as TransmitArgsModel?;
                      final device = transmitArgs?.args['device'] as Device?;
                      // final feautureName =
                      //     transmitArgs?.args['featureName'] as DeviceFeatureName;
                      return DataDetailPage(device: device);
                    },
                  ),
                ]),
            
            GoRoute(
              path: AppRoutes.aiPage,
              name: AppRoutes.aiPage,
              builder: (context, state) => const GeminiView(),
              
            ),
          ]),
          StatefulShellBranch(routes: [
            GoRoute(
                path: AppRoutes.device,
                name: AppRoutes.device,
                builder: (context, state) => const DevicePage()),
          ]),
          // Rule
          StatefulShellBranch(routes: [
            GoRoute(
                path: AppRoutes.rule,
                name: AppRoutes.rule,
                builder: (context, state) => const RulePage(),
                routes: [
                  GoRoute(
                      path: AppRoutes.addRule,
                      name: AppRoutes.addRule,
                      builder: (context, state) => const AddRulePage(),
                      routes: [
                        GoRoute(
                            path: AppRoutes.ruleSensorTrigger,
                            name: AppRoutes.ruleSensorTrigger,
                            builder: (context, state) {
                              // 1. 從 extra 取得傳遞的參數模型
                              final transmitArgs =
                                  state.extra as TransmitArgsModel?;
                              // 2. 提取 rule (可能為 null) 與 mode
                              final AutomationRule? rule =
                                  transmitArgs?.args['rule'] as AutomationRule?;
                              final opMode = transmitArgs?.operationMode ??
                                  OperationMode.uiCreate;
                              return RuleSensorTriggerPage(
                                  rule: rule, operationMode: opMode);
                            }),
                        GoRoute(
                            path: AppRoutes.ruleTimer,
                            name: AppRoutes.ruleTimer,
                            builder: (context, state) {
                              final transmitArgs =
                                  state.extra as TransmitArgsModel?;
                              final AutomationRule? rule =
                                  transmitArgs?.args['rule'] as AutomationRule?;
                              final opMode = transmitArgs?.operationMode ??
                                  OperationMode.uiCreate;
                              return RuleTimerPage(
                                  rule: rule, operationMode: opMode);
                            }),
                        GoRoute(
                            path: AppRoutes.ruleSchedules,
                            name: AppRoutes.ruleSchedules,
                            builder: (context, state) {
                              final transmitArgs =
                                  state.extra as TransmitArgsModel?;
                              final AutomationRule? rule =
                                  transmitArgs?.args['rule'] as AutomationRule?;
                              final opMode = transmitArgs?.operationMode ??
                                  OperationMode.uiCreate;
                              return RuleSchedulePage(
                                  rule: rule, operationMode: opMode);
                            }),
                        GoRoute(
                            path: AppRoutes.ruleManualTask,
                            name: AppRoutes.ruleManualTask,
                            builder: (context, state) {
                              final transmitArgs =
                                  state.extra as TransmitArgsModel?;
                              final AutomationRule? rule =
                                  transmitArgs?.args['rule'] as AutomationRule?;
                              final opMode = transmitArgs?.operationMode ??
                                  OperationMode.uiCreate;
                              return RuleTaskPage(
                                  rule: rule, operationMode: opMode);
                            }),
                      ]),
                ]),
          ]),
          StatefulShellBranch(routes: [
            GoRoute(
              path: AppRoutes.activity,
              name: AppRoutes.activity,
              builder: (context, state) => const ActivityPage(),
            ),
          ]),
          StatefulShellBranch(routes: [
            GoRoute(
              path: AppRoutes.setting,
              name: AppRoutes.setting,
              builder: (context, state) => const SettingPage(),
              routes: [
                GoRoute(
                    path: AppRoutes.profile,
                    name: AppRoutes.profile,
                    builder: (context, state) {
                      final transmitArgs = state.extra as TransmitArgsModel?;
                      return ProfilePage(transmitArgs: transmitArgs);
                    }),
                GoRoute(
                    path: AppRoutes.resetPassword,
                    name: AppRoutes.resetPassword,
                    builder: (context, state) {
                      final transmitArgs = state.extra as TransmitArgsModel?;
                      return ResetPasswordPage(transmitArgs: transmitArgs);
                    }),
                GoRoute(
                    path: AppRoutes.subscription,
                    name: AppRoutes.subscription,
                    builder: (context, state) {
                      final transmitArgs = state.extra as TransmitArgsModel?;
                      return SubscriptionPage(transmitArgs: transmitArgs);
                    }),
                GoRoute(
                    path: AppRoutes.theme,
                    name: AppRoutes.theme,
                    builder: (context, state) {
                      final transmitArgs = state.extra as TransmitArgsModel?;
                      return ThemePage(transmitArgs: transmitArgs);
                    }),
              ],
            ),
          ]),
        ],
      ),
      GoRoute(
        path: AppRoutes.deviceRegister,
        name: AppRoutes.deviceRegister,
        builder: (context, state) {
          return const DeviceRegisterPage();
        },
      ),
      GoRoute(
        path: AppRoutes.textFieldEdit,
        name: AppRoutes.textFieldEdit, // 這是 AppNav.pushNamed 會用到的名字
        builder: (context, state) {
          // 從 extra 提取參數，這裡我們預期傳入的是一個 Map
          final model = state.extra as TransmitArgsModel;
          return EditTextFieldPage(
            title: model.args[EditTextArgsKeys.title] ?? '',
            initialValue: model.args[EditTextArgsKeys.initialValue] ?? '',
            hint: model.args[EditTextArgsKeys.hint],
            fieldInputType: model.args[EditTextArgsKeys.fieldInputType] ??
                FieldInputType.text,
            min: model.args[EditTextArgsKeys.min],
            max: model.args[EditTextArgsKeys.max],
            decimalPlaces: model.args[EditTextArgsKeys.decimalPlaces] ?? 2,
            keyboardType:
                model.args[EditTextArgsKeys.keyboardType] ?? TextInputType.text,
            validator: model.args[EditTextArgsKeys.validator] as String?
                Function(String?)?,
            // 如果有 validator 也可以從 args 傳入
          );
        },
      ),

      //
      GoRoute(
        path: AppRoutes.scheduleTimerEdit,
        name: AppRoutes.scheduleTimerEdit,
        builder: (context, state) {
          // 預期從 extra 傳入一個 Map，包含物件本身與對應的 fieldKey
          final model = state.extra as TransmitArgsModel;
          final timer =
              model.args[ScheduleTimerEditArgsKeys.option] as ScheduleTimer;
          return ScheduleTimerEditPage(
            timer: timer,
          );
        },
      ),
    ],
  );
});
