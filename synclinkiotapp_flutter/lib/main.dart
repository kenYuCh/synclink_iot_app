import 'package:flutter/foundation.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:synclinkiotapp_client/synclinkiotapp_client.dart';
import 'package:flutter/material.dart';
import 'package:serverpod_flutter/serverpod_flutter.dart';
import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart';
import 'package:synclinkiotapp_flutter/common/providers/router_provider.dart';
import 'package:synclinkiotapp_flutter/features/setting/theme/theme_setting.dart';
import 'package:synclinkiotapp_flutter/features/setting/theme/provider.dart';


late final Client client;
late String serverUrl;

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final serverUrl = await getServerUrl();
  
  client = Client(serverUrl)
    ..connectivityMonitor = FlutterConnectivityMonitor()
    ..authSessionManager = FlutterAuthSessionManager();
  if (!kIsWeb) {
    try {
      await dotenv.load(fileName: '.env');
    } catch (_) {}
  }
  
  await client.auth.initialize(); // 初始化身份驗證
  // await client.auth.initializeGoogleSignIn(); // 初始化 Google 登入

  runApp(
      const ProviderScope(
        child: MyApp(),
      ),
  );
}

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {

    final themeState = ref.watch(themeProvider);
    final router = ref.watch(routerProvider); // 獲取手寫的路由器
    
    
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      themeMode: themeState.isDarkMode ? ThemeMode.dark : ThemeMode.light,
      routerConfig: router,
      theme: ThemeData(
        useMaterial3: true, 
        brightness: Brightness.light,
        fontFamily: themeState.fontFamily,
        textTheme: buildTextTheme(ThemeData.light().textTheme, themeState),
      ),
      darkTheme: ThemeData(
        brightness: Brightness.dark,
        useMaterial3: true,
        fontFamily: themeState.fontFamily,
        textTheme: buildTextTheme(ThemeData.dark().textTheme, themeState),
      ),
    );
  }
}



// zX7798735@zx

/*
BottomBarNav 之間跳轉 使用 goNamed

要返回有BackArrow 要使用 pushNamed

如果你在 /device 使用 push('/add-rule')： 導航棧變成：[/device] -> [/add-rule]。這時你可以點返回回到 /device。
如果你在 /device 使用 go('/add-rule')： 導航棧會根據路由表決定。如果 add-rule 在路由表裡不是 device 的子路由，導航棧會直接變成：[/add-rule]（原本的 /device 被踢掉了），這就是為什麼你的返回鍵會消失。

*/