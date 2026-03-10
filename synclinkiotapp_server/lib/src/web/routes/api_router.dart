import 'dart:async';
import 'dart:convert';
import 'package:serverpod/serverpod.dart';
import 'package:synclinkiotapp_server/src/generated/models/rule/rule_model.dart';

class ApiRuleCrudModule extends Route {
  @override
  void injectIn(RelicRouter router) {
    // Register multiple routes with path parameters
    router
      ..get('/', _list)
      ..get('/:id', _get);
  }

  // Handler methods
  Future<Result> _list(Request request) async {
    final session = await request.session;
    var model = await AutomationRule.db.find(session);
    return Response.ok(
      body: Body.fromString(
        jsonEncode(model.map((u) => u.toJson()).toList()),
        mimeType: MimeType.json,
      ),
    );
  }

  static const _idParam = IntPathParam(#id);
  Future<Result> _get(Request request) async {
    int ruleId = request.pathParameters.get(_idParam);
    final session = await request.session;
    final model = await AutomationRule.db.findById(session, ruleId);

    if (model == null) {
      return Response.notFound(
        body: Body.fromString('Rule not found'),
      );
    }

    return Response.ok(
      body: Body.fromString(
        jsonEncode(model.toJson()),
        mimeType: MimeType.json,
      ),
    );
  }

  @override
  FutureOr<Result> handleCall(Session session, Request request) {
    // TODO: implement handleCall
    throw UnimplementedError();
  }
}
