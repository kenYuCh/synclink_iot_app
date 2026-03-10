import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:synclinkiotapp_client/synclinkiotapp_client.dart';
import 'package:synclinkiotapp_flutter/common/utils/snackbar_utils.dart';
import 'package:synclinkiotapp_flutter/features/device/device_provider.dart';
import 'package:synclinkiotapp_flutter/main.dart';

/// 編輯設備功能指標的 label 與 unit
Future<void> showFeatureEditDialog(
  BuildContext context,
  WidgetRef ref,
  DeviceFeatureName feature,
) async {
  if (feature.id == null) {
    showError(context, '此功能無法編輯');
    return;
  }
  await showDialog(
    context: context,
    builder: (ctx) => _FeatureEditDialogContent(
      ref: ref,
      feature: feature,
    ),
  );
}

class _FeatureEditDialogContent extends StatefulWidget {
  final WidgetRef ref;
  final DeviceFeatureName feature;

  const _FeatureEditDialogContent({
    required this.ref,
    required this.feature,
  });

  @override
  State<_FeatureEditDialogContent> createState() => _FeatureEditDialogContentState();
}

class _FeatureEditDialogContentState extends State<_FeatureEditDialogContent> {
  late final TextEditingController _labelController;
  late final TextEditingController _unitController;
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _labelController = TextEditingController(text: widget.feature.label ?? widget.feature.name);
    _unitController = TextEditingController(text: widget.feature.unit);
  }

  @override
  void dispose() {
    _labelController.dispose();
    _unitController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text('編輯 ${widget.feature.name}'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(
            controller: _labelController,
            decoration: const InputDecoration(
              labelText: '顯示名稱（Label）',
              hintText: '例如：溫度、濕度',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _unitController,
            decoration: const InputDecoration(
              labelText: '單位（Unit）',
              hintText: '例如：°C、%、lux',
              border: OutlineInputBorder(),
            ),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('取消'),
        ),
        FilledButton(
          onPressed: _isLoading ? null : _onSave,
          child: _isLoading
              ? const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(strokeWidth: 2))
              : const Text('儲存'),
        ),
      ],
    );
  }

  Future<void> _onSave() async {
    setState(() => _isLoading = true);
    try {
      final updated = await client.deviceFeatureName.update(
        widget.feature.copyWith(
          label: _labelController.text.trim().isEmpty ? null : _labelController.text.trim(),
          unit: _unitController.text.trim(),
        ),
      );
      if (!mounted) return;
      if (updated != null) {
        widget.ref.invalidate(appDevicesProvider);
        showSuccess(context, '已儲存');
        Navigator.pop(context);
      } else {
        showError(context, '儲存失敗');
      }
    } catch (e) {
      if (mounted) showError(context, e.toString());
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }
}
