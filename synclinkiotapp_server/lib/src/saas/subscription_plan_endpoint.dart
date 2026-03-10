import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';
import 'package:synclinkiotapp_server/src/generated/protocol.dart';

// 管理配額與計費
// 負責檢查使用者目前的點數是否超過訂閱方案。

class SubscriptionEndpoint extends Endpoint {
  // // 取得使用者當前的點數使用狀況與費用概覽
  Future<Map<String, dynamic>?> getBillingSummary(Session session) async {
    final authUserId = session.authenticated?.authUserId;
    if(authUserId == null) return null;
    // // 1. 抓取訂閱方案
    var sub = await Subscription.db.findFirstRow(
      session,
      where: (t) => t.authUser.id.equals(authUserId),
      include: Subscription.include(plan: SubscriptionPlan.include()),
    );

    // 2. 計算總點數 (不分 Hub 或子設備)
    var currentPointCount = await ActiveServicePoint.db.count(
      session,
      where: (t) => t.device.authUserId.equals(authUserId) & t.isPaid.equals(true),
    );

    int baseLimit = sub?.plan?.basePointLimit ?? 0;
    int extraPoints = (currentPointCount > baseLimit) ? (currentPointCount - baseLimit) : 0;
    double extraCost = extraPoints * (sub?.plan?.extraPointPrice ?? 0.0);

    return {
      'planName': sub?.plan?.name ?? '無方案',
      'currentPoints': currentPointCount,
      'baseLimit': baseLimit,
      'extraPoints': extraPoints,
      'estimatedExtraCost': extraCost,
    };
  }
}