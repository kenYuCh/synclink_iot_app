import 'package:serverpod/serverpod.dart';
import 'package:synclinkiotapp_server/src/generated/protocol.dart';


class GeminiAiRepository {
  static Future<GeminiAiModel> save(Session session, GeminiAiModel model) async {
    return await GeminiAiModel.db.insertRow(session, model);
  }
  static Future<List<GeminiAiModel>> getAll(Session session) async {
    return await GeminiAiModel.db.find(
      session,
      orderBy: (t) => t.date,
      orderDescending: true,
    );
  }
}