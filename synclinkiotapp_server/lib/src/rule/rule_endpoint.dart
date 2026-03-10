// Rule Endpoint：依 system_iot_design.md 實作 CRUD
import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';
import 'package:synclinkiotapp_server/src/auth/authenticated_endpoint.dart';
import 'package:synclinkiotapp_server/src/generated/protocol.dart';

class RuleEndpoint extends AuthenticatedEndpoint {
  Future<List<AutomationRule>> getRules(Session session) async {
    return AutomationRule.db.find(
      session,
      include: AutomationRule.include(
        authUser: AuthUser.include(),
        sensorTrigger: RuleSensorTriggerModel.include(),
      ),
    );
  }
  /// 取得當前使用者的所有規則
  Future<List<AutomationRule>> getMyRules(
    Session session,
  ) async {
      final authUserId = session.currentAuthUserId;
    if (authUserId == null) throw Exception('需先登入');

    final rules = await AutomationRule.db.find(
      session,
      where: (t) {
        return t.authUserId.equals(authUserId);
      },
      include: AutomationRule.include(
        authUser: AuthUser.include(),
        sensorTrigger: RuleSensorTriggerModel.include(
          rule: AutomationRule.include(),
        ),
        manualTask: RuleManualTaskModel.include(
          rule: AutomationRule.include(),
        ),
        timer: RuleTimerModel.include(
          rule: AutomationRule.include(),
        ),
        schedule: RuleScheduleModel.include(
          rule: AutomationRule.include(),
        ),
      ),
    );
    print('!!!!!!!!!!! getMyRules: ${rules.toJson()}');
    return rules;
  }

  /// 新增規則：先插入子模型，再插入主規則
  Future<AutomationRule> createRule(Session session, AutomationRule rule) async {
    final authUserId = session.currentAuthUserId;
    if (authUserId == null) throw Exception('需先登入');
    print('!!!!!!!!!!! Create Rule: ${rule.toJson()}');
    return await session.db.transaction((transaction) async {
      // 必須先插入子模型，取得 id 後再插入主表，否則 automation_rule.sensor_trigger_id 會是 NULL
      if (rule.sensorTrigger != null) {
        final st = await RuleSensorTriggerModel.db.insertRow(session, rule.sensorTrigger!, transaction: transaction);
        rule.sensorTriggerId = st.id;
        rule.sensorTrigger = st;
      }
      if (rule.manualTask != null) {
        final mt = await RuleManualTaskModel.db.insertRow(session, rule.manualTask!, transaction: transaction);
        rule.manualTaskId = mt.id;
        rule.manualTask = mt;
      }
      if (rule.timer != null) {
        final t = await RuleTimerModel.db.insertRow(session, rule.timer!, transaction: transaction);
        rule.timerId = t.id;
        rule.timer = t;
      }
      if (rule.schedule != null) {
        final s = await RuleScheduleModel.db.insertRow(session, rule.schedule!, transaction: transaction);
        rule.scheduleId = s.id;
        rule.schedule = s;
      }
      return await AutomationRule.db.insertRow(session, rule, transaction: transaction);
    });
   
  }

  /// 更新規則：先更新/插入子模型，再更新主表
  Future<AutomationRule> updateRule(Session session, AutomationRule rule) async {
    final authUserId = session.currentAuthUserId;
    if (authUserId == null) throw Exception('需先登入');

    final existing = await AutomationRule.db.findById(session, rule.id!);
    if (existing == null) throw Exception('規則不存在');
    if (existing.authUserId != authUserId) throw Exception('無權限');

    return await session.db.transaction((transaction) async {
      // 更新或插入子模型
      if (rule.sensorTrigger != null) {
        if (rule.sensorTrigger!.id != null) {
          await RuleSensorTriggerModel.db.updateRow(session, rule.sensorTrigger!, transaction: transaction);
        } else {
          final st = await RuleSensorTriggerModel.db.insertRow(session, rule.sensorTrigger!, transaction: transaction);
          rule.sensorTriggerId = st.id;
          rule.sensorTrigger = st;
        }
      }
      if (rule.manualTask != null) {
        if (rule.manualTask!.id != null) {
          await RuleManualTaskModel.db.updateRow(session, rule.manualTask!, transaction: transaction);
        } else {
          final mt = await RuleManualTaskModel.db.insertRow(session, rule.manualTask!, transaction: transaction);
          rule.manualTaskId = mt.id;
          rule.manualTask = mt;
        }
      }
      if (rule.timer != null) {
        if (rule.timer!.id != null) {
          await RuleTimerModel.db.updateRow(session, rule.timer!, transaction: transaction);
        } else {
          final t = await RuleTimerModel.db.insertRow(session, rule.timer!, transaction: transaction);
          rule.timerId = t.id;
          rule.timer = t;
        }
      }
      if (rule.schedule != null) {
        if (rule.schedule!.id != null) {
          await RuleScheduleModel.db.updateRow(session, rule.schedule!, transaction: transaction);
        } else {
          final s = await RuleScheduleModel.db.insertRow(session, rule.schedule!, transaction: transaction);
          rule.scheduleId = s.id;
          rule.schedule = s;
        }
      }
      return await AutomationRule.db.updateRow(session, rule, transaction: transaction);
    });
  }

  /// 刪除規則
  Future<void> deleteRule(Session session, int ruleId) async {
    final authUserId = session.currentAuthUserId;
    if (authUserId == null) throw Exception('需先登入');

    final existing = await AutomationRule.db.findById(session, ruleId);
    if (existing == null) throw Exception('規則不存在');
    if (existing.authUserId != authUserId) throw Exception('無權限');

    await AutomationRule.db.deleteRow(session, existing);
  }

  /// 切換規則啟用狀態
  Future<AutomationRule> toggleRule(
      Session session, int ruleId, bool enabled) async {
    final authUserId = session.currentAuthUserId;
    if (authUserId == null) throw Exception('需先登入');

    final existing = await AutomationRule.db.findById(session, ruleId);
    if (existing == null) throw Exception('規則不存在');
    if (existing.authUserId != authUserId) throw Exception('無權限');

    final updated = existing.copyWith(enabled: enabled);
    final rows = await AutomationRule.db.updateRow(session, updated);
    final cacheKey = 'rule_state_${rows.id}';
    if (rows.enabled == false) { // ....
      await session.caches.global.invalidateKey(cacheKey);
    } else {
      // session.caches.global.put(cacheKey);
    }
    // ....
    // ....
    // ....
    return rows;
  }
}
