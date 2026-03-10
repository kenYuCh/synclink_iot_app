

import 'package:flutter/material.dart';
import 'package:synclinkiotapp_flutter/common/models/transmit_data_model.dart';
import 'package:synclinkiotapp_flutter/components/app_list_tile.dart';

class SubscriptionPage extends StatefulWidget {
  const SubscriptionPage({super.key, TransmitArgsModel? transmitArgs});

  @override
  State<SubscriptionPage> createState() => _SubscriptionPageState();
}

class _SubscriptionPageState extends State<SubscriptionPage> {
  // 這些狀態未來應由 Riverpod 從 Serverpod 獲取
  bool _isAutoRenew = true;
  String _currentPlan = '家庭專業版 (年度)';
  String _expiryDate = '2026-12-31';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('訂閱管理')),
      body: ListView(
        padding: const EdgeInsets.symmetric(vertical: 16),
        children: [
          _buildCurrentPlanCard(),
          const SizedBox(height: 24),
          _buildSectionTitle('續約設定'),
          _buildAutoRenewToggle(),
          const SizedBox(height: 24),
          _buildSectionTitle('可更換方案'),
          _buildPlanOption(context, '基礎免費版', '限制 3 台設備', 'Free'),
          _buildPlanOption(context, '個人進階版', '無限設備、15天紀錄', '\$60/月'),
          _buildPlanOption(context, '家庭旗艦版', '多成員共享、30天紀錄', '\$150/月', isRecommended: true),
        ],
      ),
    );
  }

  // 1. 目前方案卡片
  Widget _buildCurrentPlanCard() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: LinearGradient(colors: [Colors.blue.shade700, Colors.blue.shade400]),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [BoxShadow(color: Colors.blue.withOpacity(0.3), blurRadius: 10, offset: const Offset(0, 5))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('目前訂閱', style: TextStyle(color: Colors.white70, fontSize: 14)),
          const SizedBox(height: 8),
          Text(_currentPlan, style: const TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('到期日: $_expiryDate', style: const TextStyle(color: Colors.white70)),
              const Text('使用中', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
            ],
          ),
        ],
      ),
    );
  }

  // 2. 自動續約開關 (含驗證邏輯)
  Widget _buildAutoRenewToggle() {
    return SwitchListTile(
      secondary: const Icon(Icons.sync_alt, color: Colors.blue),
      title: const Text('自動續約'),
      subtitle: const Text('於方案到期日自動扣款續約'),
      value: _isAutoRenew,
      activeColor: Colors.blue,
      onChanged: (value) async {
        if (value == false) {
          // 關閉續約需要嚴謹驗證
          bool confirm = await _showSecurityCheck('您確定要關閉自動續約嗎？這將導致功能在到期後自動降級。');
          if (confirm) setState(() => _isAutoRenew = false);
        } else {
          setState(() => _isAutoRenew = true);
        }
      },
    );
  }

  // 3. 方案選項列表
  Widget _buildPlanOption(BuildContext context, String name, String desc, String price, {bool isRecommended = false}) {
    return AppListTile(
      title: name,
      subtitle: desc,
      trailing: Text(price, style: const TextStyle(color: Colors.blue, fontWeight: FontWeight.bold)),
      onTap: () {
        // 跳轉到支付驗證頁面 (這裡也可以用 Navigator.push 跳轉至一個 PaymentPage)
      },
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 0, 24, 8),
      child: Text(title, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.grey)),
    );
  }

  // 嚴謹驗證對話框
  Future<bool> _showSecurityCheck(String message) async {
    return await showDialog<bool>(
          context: context,
          builder: (c) => AlertDialog(
            title: const Text('安全驗證'),
            content: Text(message),
            actions: [
              TextButton(onPressed: () => Navigator.pop(c, false), child: const Text('取消')),
              ElevatedButton(
                onPressed: () => Navigator.pop(c, true),
                style: ElevatedButton.styleFrom(backgroundColor: Colors.blue, foregroundColor: Colors.white),
                child: const Text('確認'),
              ),
            ],
          ),
        ) ??
        false;
  }
}