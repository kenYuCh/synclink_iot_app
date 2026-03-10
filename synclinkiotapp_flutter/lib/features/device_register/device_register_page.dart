// 設備註冊 - Stepper 流程
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:synclinkiotapp_client/synclinkiotapp_client.dart';
import 'package:synclinkiotapp_flutter/common/nav/goto_page.dart';
import 'package:synclinkiotapp_flutter/common/providers/app_data_provider.dart';
import 'package:synclinkiotapp_flutter/common/utils/snackbar_utils.dart';
import 'package:synclinkiotapp_flutter/components/app_radio_select_title.dart';
import 'package:synclinkiotapp_flutter/components/app_text_field.dart';
import 'package:synclinkiotapp_flutter/main.dart';

class DeviceRegisterPage extends ConsumerStatefulWidget {
  const DeviceRegisterPage({super.key});

  @override
  ConsumerState<DeviceRegisterPage> createState() => _DeviceRegisterPageState();
}

class _DeviceRegisterPageState extends ConsumerState<DeviceRegisterPage> {
  int _currentStep = 0;
  late final TextEditingController _snController;
  bool _isLoading = false;
  Device? _provisionedDevice;

  @override
  void initState() {
    super.initState();
    _snController = TextEditingController();
  }

  @override
  void dispose() {
    _snController.dispose();
    super.dispose();
  }

  Product? _getSelectedProduct() {
    final selected = ref.read(appEditListTileProvider('device_register_model'));
    if (selected is Product) return selected;
    final products = ref.read(appProductsProvider).value;
    return products?.isNotEmpty == true ? products!.first : null;
  }

  String _getSelectedModelName() {
    final selected = ref.read(appEditListTileProvider('device_register_model'));
    if (selected is Product) return selected.model;
    final products = ref.read(appProductsProvider).value;
    return products?.isNotEmpty == true ? products!.first.model : '';
  }

  Future<void> _runDirectProvision() async {
    final sn = _snController.text.trim();
    final modelName = _getSelectedModelName();
    if (sn.isEmpty) {
      showError(context, '請輸入設備序號');
      return;
    }
    if (modelName.isEmpty) {
      showError(context, '請選擇產品型號');
      return;
    }

    setState(() => _isLoading = true);
    try {
      final device = await client.deviceProvision.provision(sn, modelName);
      if (device != null && mounted) {
        final product = _getSelectedProduct();
        final displayName = (product?.name.isNotEmpty == true) ? product!.name : device.sn;
        final updated = await client.device.update(
          device.copyWith(displayName: displayName),
        );
        setState(() {
          _provisionedDevice = device;
          _isLoading = false;
        });
        if (mounted) {
          if (updated != null) {
            showSuccess(context, '配對成功');
            AppNav.pop(context);
          } else {
            showError(context, '更新設備名稱失敗，但配對已完成');
          }
        }
      } else {
        setState(() => _isLoading = false);
        if (mounted) showError(context, '配對失敗');
      }
    } catch (e) {
      setState(() => _isLoading = false);
      if (mounted) showError(context, e.toString());
    }
  }

  @override
  Widget build(BuildContext context) {
    final products = ref.watch(appProductsProvider).value;
    return Scaffold(
      appBar: AppBar(
        title: const Text('設備註冊'),
        leading: IconButton(
          onPressed: () => AppNav.pop(context),
          icon: const Icon(Icons.arrow_back),
        ),
      ),
      body: Stepper(
        currentStep: _currentStep,
        onStepContinue: () {
          if (_currentStep == 0) {
            final sn = _snController.text.trim();
            final modelName = _getSelectedModelName();
            if (sn.isEmpty) {
              showError(context, '請輸入設備序號');
              return;
            }
            if (modelName.isEmpty) {
              showError(context, '請選擇產品型號');
              return;
            }
            setState(() => _currentStep = 1);
          } else if (_currentStep == 1) {
            _runDirectProvision();
          }
        },
        onStepCancel: () {
          if (_currentStep > 0) {
            setState(() => _currentStep--);
          }
        },
        controlsBuilder: (context, details) {
          return Padding(
            padding: const EdgeInsets.only(top: 16),
            child: Row(
              children: [
                FilledButton(
                  onPressed: _isLoading ? null : details.onStepContinue,
                  child: _currentStep == 1
                      ? (_isLoading
                          ? const SizedBox(
                              width: 20,
                              height: 20,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            )
                          : const Text('執行直接配對'))
                      : const Text('下一步'),
                ),
                const SizedBox(width: 12),
                if (_currentStep > 0)
                  TextButton(
                    onPressed: _isLoading ? null : details.onStepCancel,
                    child: const Text('上一步'),
                  ),
              ],
            ),
          );
        },
        steps: [
          // Step 1: 選擇產品、輸入序號
          Step(
            title: const Text('設備資訊'),
            subtitle: const Text('選擇型號與輸入序號'),
            isActive: _currentStep >= 0,
            state: _currentStep > 0 ? StepState.complete : StepState.indexed,
            content: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Text('SN（設備序號）', style: TextStyle(fontWeight: FontWeight.w500)),
                const SizedBox(height: 8),
                AppTextField(
                  labelText: '設備序號',
                  hintText: '請輸入設備序號',
                  controller: _snController,
                  onChanged: (_) {},
                ),
                const SizedBox(height: 16),
                const Text('Model（產品型號）', style: TextStyle(fontWeight: FontWeight.w500)),
                const SizedBox(height: 8),
                AppRadioTile<Product>(
                  title: '產品型號',
                  fieldKey: 'device_register_model',
                  options: products ?? [],
                  initialValue: products?.isNotEmpty == true ? products!.first : null,
                  labelMapper: (m) => m.name.isNotEmpty ? m.name : m.model,
                  itemKey: (m) => m.model,
                ),
              ],
            ),
          ),
          // Step 2: 直接配對（完成後自動以 product.name 作為 displayName 並結束）
          Step(
            title: const Text('直接配對'),
            subtitle: const Text('執行配對後自動完成註冊（設備名稱使用產品名稱）'),
            isActive: _currentStep >= 1,
            state: StepState.indexed,
            content: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '將執行 provision，一次完成綁定並取得 MQTT 憑證。',
                  style: TextStyle(
                    fontSize: 14,
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
                ),
                if (_provisionedDevice != null) ...[
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.green.shade50,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Row(
                      children: [
                        Icon(Icons.check_circle, color: Colors.green.shade700),
                        const SizedBox(width: 8),
                        Text('配對成功：${_provisionedDevice!.sn}'),
                      ],
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}
