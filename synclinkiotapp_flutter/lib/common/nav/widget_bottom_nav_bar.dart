import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:synclinkiotapp_flutter/common/ui_export.dart';

class AppBottomNavBar extends StatelessWidget {
  const AppBottomNavBar({required this.navigationShell, super.key});
  final StatefulNavigationShell navigationShell;
  @override
  Widget build(BuildContext context) {
    
    return Scaffold(
      body: navigationShell, // 這會顯示當前 Branch 的頁面
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: navigationShell.currentIndex,
        elevation:0,
        selectedItemColor: context.cs.primary,
        unselectedItemColor: context.cs.onSurfaceVariant,
        selectedLabelStyle: TextStyle(fontSize: context.tt.labelLarge?.fontSize ?? 16),
        showSelectedLabels: true,
        showUnselectedLabels: true,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.dashboard), label: 'Dashboard'),
          BottomNavigationBarItem(icon: Icon(Icons.devices), label: 'Device'),
          BottomNavigationBarItem(icon: Icon(Icons.rule), label: 'Rule'),
          BottomNavigationBarItem(icon: Icon(Icons.note), label: 'Activity'),
          BottomNavigationBarItem(icon: Icon(Icons.settings), label: 'Setting'),
        ],
        onTap: (index) {
          // 切換分頁，並保持狀態
          navigationShell.goBranch(
            index,
            initialLocation: index == navigationShell.currentIndex,
          );
        },
      ),
    );
  }
}