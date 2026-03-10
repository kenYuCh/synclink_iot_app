import 'package:serverpod/serverpod.dart';
import 'package:synclinkiotapp_server/src/auth/authenticated_endpoint.dart';
import 'package:synclinkiotapp_server/src/helper/database_exception.dart';
import '../generated/protocol.dart';

// 管理員專用產品管理
class AdminProductEndpoint extends AuthenticatedEndpoint {
  // @override
  // Set<Scope> get requiredScopes => isSystem;

  Future<Product?> createProduct(Session session, Product product) async {
    try {
      return await Product.db.insertRow(session, product);
    } catch (e) {
      DbErrorHandler.handleUpdateError(e, session);
      rethrow; // 捕捉任何意外的資料庫寫入錯誤
    }
  }

  Future<Product?> addFeatureToProduct(Session session, int productId, String featureName) async {
    try {
      // 1. 取得產品
      var product = await Product.db.findById(session, productId);
      print("product found");
      if (product == null) return null;

      // 2. 取得功能名稱 Model
      var featureNameObj = await DeviceFeatureName.db.findFirstRow(
        session, 
        where: (t) => t.name.equals(featureName)
      );

      if (featureNameObj == null) {
        print("featureNameObj is null");
        return null;
      }

      // --- 關鍵修復區 ---
      // 如果 defaultFeatures 是 null，先幫它建立一個空列表，否則 ?.add 會失效
      product.defaultFeatures ??= []; 

      // 檢查是否重複
      bool alreadyHasFeature = product.defaultFeatures!.any((f) => f.name == featureName);
      if (alreadyHasFeature) {
        print("alreadyHasFeature: is already has this feature");
        return null;
      }

      // 執行新增 (此時絕對不會是 null)
      product.defaultFeatures!.add(featureNameObj);
      // ----------------
      print("product.defaultFeatures: ${product.defaultFeatures}");
      return await Product.db.updateRow(
        session, 
        product,
        columns: (t) => [t.defaultFeatures], 
      );
    } catch (e) {
      DbErrorHandler.handleUpdateError(e, session);
      rethrow;
    }
  }
  

  Future<Product?> removeFeatureFromProduct(Session session, Product product, String featureName) async {
    try {
      var featureNameObj = await DeviceFeatureName.db.findFirstRow(session, where: (t) => t.name.equals(featureName));
      if (featureNameObj == null) {
        return null; // 捕捉任何意外的資料庫查詢錯誤
      }
      product.defaultFeatures?.remove(featureNameObj);
    } catch (e) {
      DbErrorHandler.handleUpdateError(e, session);
      rethrow; // 捕捉任何意外的資料庫寫入錯誤
    }
    return await Product.db.updateRow(session, product);
  }

  Future<Product?> getProductById(Session session, int id) async {
    try {
      return await Product.db.findById(session, id);
    } catch (e) {
      DbErrorHandler.handleUpdateError(e, session);
      rethrow; // 捕捉任何意外的資料庫查詢錯誤
    }
  }

  Future<Product?> getProductByName(Session session, String name) async {
    try {
      return await Product.db.findFirstRow(session, where: (t) => t.name.equals(name));
    } catch (e) {
      DbErrorHandler.handleUpdateError(e, session);
      rethrow; // 捕捉任何意外的資料庫查詢錯誤
    }
  }

  Future<List<Product>> getAllProducts(Session session) async {
    try {
      return await Product.db.find(session);
    } catch (e) {
      DbErrorHandler.handleUpdateError(e, session);
      rethrow; // 捕捉任何意外的資料庫查詢錯誤
    }
  }

  Future<List<Product>> getProductsByIsUsed(Session session, bool isUsed) async {
    try {
      return await Product.db.find(session, where: (t) => t.isUsed.equals(isUsed));
    } catch (e) {
      DbErrorHandler.handleUpdateError(e, session);
      rethrow; // 捕捉任何意外的資料庫查詢錯誤
    }
  }

  Future<Product?> updateProduct(Session session, Product product) async {
    try {
      return await Product.db.updateRow(session, product);
    } catch (e) {
      DbErrorHandler.handleUpdateError(e, session);
      rethrow; // 捕捉任何意外的資料庫寫入錯誤
    }
  }

  Future<Product?> deleteProduct(Session session, int id) async {
    try {
      return await Product.db.deleteRow(session, await Product.db.findById(session, id) as Product);
    } catch (e) {
      DbErrorHandler.handleUpdateError(e, session);
      rethrow; // 捕捉任何意外的資料庫刪除錯誤
    }
  }

}





