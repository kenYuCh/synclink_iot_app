import 'package:serverpod/serverpod.dart';
import 'package:synclinkiotapp_server/src/auth/authenticated_endpoint.dart';
import 'package:synclinkiotapp_server/src/generated/protocol.dart';
import 'package:synclinkiotapp_server/src/gemini/gemini_ai_repo.dart';
import 'package:synclinkiotapp_server/src/gemini/gemini_ai_service.dart';

// lib/src/endpoints/gemini_ai_endpoint.dart
class GeminiAiEndpoint extends AuthenticatedEndpoint {
  //
  Future<GeminiAiModel?> generateGeminiText(
    Session session, String ingredients,
  ) async {
    if (session.currentAuthUserId == null) return null;
    try {
      //
      final result = await GeminiAiService.generateContent(
        session,
        ingredients, // asked
      );
      // 2. 儲存到資料庫
      final content = await GeminiAiRepository.save(session, result);
      return content;

    } catch (e) {
      rethrow;
    }
  }

  Future<List<GeminiAiModel>?> getGeminiTileText(Session session) async {
    if (session.currentAuthUserId == null) return null;
    return await GeminiAiRepository.getAll(session);
  }
}
