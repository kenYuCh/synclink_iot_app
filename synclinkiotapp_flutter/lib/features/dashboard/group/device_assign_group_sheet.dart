import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:synclinkiotapp_client/synclinkiotapp_client.dart';
import 'package:synclinkiotapp_flutter/common/utils/snackbar_utils.dart';
import 'package:synclinkiotapp_flutter/features/dashboard/group/group_service.dart';
import 'package:synclinkiotapp_flutter/features/device/device_provider.dart';
import 'package:synclinkiotapp_flutter/features/dashboard/group/group_provider.dart';
import 'package:synclinkiotapp_flutter/features/device/device_service.dart';
import 'package:synclinkiotapp_flutter/main.dart';

// /// 將設備加入到案場/區域
void showDeviceAssignGroupSheet(
    BuildContext context, WidgetRef ref, Device device) {
  final navigatorContext = context;
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    builder: (context) {
      return SafeArea(
          child: Padding(
        padding: const EdgeInsets.all(20),
        child: _DeviceAssignGroupSheetContent(
          parentContext: navigatorContext,
          ref: ref,
          device: device,
        ),
      ));
    },
  );
}

class _DeviceAssignGroupSheetContent extends ConsumerStatefulWidget {
  final BuildContext parentContext;
  final WidgetRef ref;
  final Device device;

  const _DeviceAssignGroupSheetContent({
    required this.parentContext,
    required this.ref,
    required this.device,
  });

  @override
  ConsumerState<_DeviceAssignGroupSheetContent> createState() =>
      _DeviceAssignGroupSheetContentState();
}

class _DeviceAssignGroupSheetContentState
    extends ConsumerState<_DeviceAssignGroupSheetContent> {
  Group? _selectedGroup;
  Area? _selectedArea;
  bool _isLoading = false;

  late List<Group>? groups = [];
  late List<Area>? areas = [];

  @override
  void initState() {
    super.initState();
    _init();
  }

  void _init() {
    groups = ref.read(appGroupsProvider);
    
    final group = groups?.firstWhere((t) {
      return t.id == widget.device.groupId;
    });

    _selectedGroup = group;

    if (_selectedGroup != null) {
      _selectedGroup = group;
      _selectedArea = _selectedGroup!.areas?.firstWhere((t) => t.id == widget.device.areaId);
    }
  }

  @override
  Widget build(BuildContext context) {
    final List<Area> currentAvailableAreas = _selectedGroup?.areas ?? [];
    return AlertDialog(
      title: Text("Check"),
      content: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                '將設備加入案場/區域',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 8),
              Text(
                widget.device.displayName ?? widget.device.sn,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: Theme.of(context).hintColor,
                    ),
              ),
              const SizedBox(height: 20),
              Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  DropdownButtonFormField<Group>(
                    value: _selectedGroup,
                    decoration: const InputDecoration(
                      labelText: '案場',
                      border: OutlineInputBorder(),
                    ),
                    items: groups
                        ?.map((g) => DropdownMenuItem(
                              value: g,
                              child: Text(g.name),
                            ))
                        .toList(),
                    onChanged: (v) {
                      setState(() {
                        _selectedGroup = v;
                        _selectedArea = null;
                      });
                      print("Select: ${_selectedGroup!.name}");
                    },
                  ),

                  const SizedBox(height: 20),

                  DropdownButtonFormField<Area>(
                    value: _selectedArea,
                    decoration: const InputDecoration(
                      labelText: '區域',
                      border: OutlineInputBorder(),
                    ),
                    items: currentAvailableAreas.map((a) => DropdownMenuItem(
                              value: a,
                              child: Text(a.name),
                            ))
                        .toList(),
                    onChanged: _selectedGroup == null ? null : (v) {
                      setState(() {
                        _selectedArea = v;
                      });
                    },
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
            onPressed: () => Navigator.pop(context), child: const Text('取消')),
        FilledButton(
          onPressed: _onSubmit,
          child: const Text('建立'),
        ),
      ],
    );
  }

  Future<void> _onSubmit() async {
    final g = _selectedGroup;
    if (g?.id == null) {
      showError(widget.parentContext, '請選擇案場');
      return;
    }
    
    setState(() => _isLoading = true);

    try {
      final copyDevice =  widget.device.copyWith(
        groupId: g!.id,
        areaId: _selectedArea?.id,
      );
      final device = await ref.watch(deviceServiceProvider).update(copyDevice);
      if (!mounted) return;
      if (device != null) {
        showSuccess(context, '已加入 ${g.name}${_selectedArea != null ? ' / ${_selectedArea!.name}' : ''}');
        Navigator.pop(context);
      } else {
        showError(context, '更新失敗');
      }
    } catch (e) {
      if (mounted) showError(context, e.toString());
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }
}
