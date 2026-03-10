import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart';
import 'package:synclinkiotapp_client/synclinkiotapp_client.dart';
import 'package:synclinkiotapp_flutter/common/utils/snackbar_utils.dart';
import 'package:synclinkiotapp_flutter/features/dashboard/group/group_provider.dart';
import 'package:synclinkiotapp_flutter/features/dashboard/group/group_service.dart';
import 'package:synclinkiotapp_flutter/main.dart';

// /// 顯示設備分類與邀請功能選單
void showGroupAreaInvitationSheet(BuildContext context, WidgetRef ref) {
  final navigatorContext = context;
  showModalBottomSheet(
    context: context,
    builder: (sheetContext) => SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text('設備分類與分享', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 16),
            ListTile(
              leading: const Icon(Icons.folder_outlined),
              title: const Text('建立案場'),
              subtitle: const Text('建立新案場以分類設備'),
              onTap: () {
                Navigator.pop(sheetContext);
                _showCreateGroupDialog(navigatorContext, ref);
              },
            ),
            ListTile(
              leading: const Icon(Icons.location_on_outlined),
              title: const Text('建立區域'),
              subtitle: const Text('在案場下建立區域（如溫室、分區）'),
              onTap: () {
                Navigator.pop(sheetContext);
                _showCreateAreaDialog(navigatorContext, ref);
              },
            ),
            ListTile(
              leading: const Icon(Icons.share_outlined),
              title: const Text('產生邀請碼'),
              subtitle: const Text('邀請他人加入案場並共享設備'),
              onTap: () {
                Navigator.pop(sheetContext);
                _showCreateInvitationDialog(navigatorContext, ref);
              },
            ),
            ListTile(
              leading: const Icon(Icons.login_outlined),
              title: const Text('兌換邀請碼'),
              subtitle: const Text('輸入邀請碼加入案場'),
              onTap: () {
                Navigator.pop(sheetContext);
                _showRedeemInvitationDialog(navigatorContext, ref);
              },
            ),
          ],
        ),
      ),
    ),
  );
}


// Select Groups
Future<void> _showCreateGroupDialog(BuildContext context, WidgetRef ref) async {
  await showDialog(
    context: context,
    builder: (ctx) => _CreateGroupDialogContent(
      parentContext: context,
      ref: ref,
    ),
  );
}

class _CreateGroupDialogContent extends StatefulWidget {
  final BuildContext parentContext;
  final WidgetRef ref;

  const _CreateGroupDialogContent({required this.parentContext, required this.ref});

  @override
  State<_CreateGroupDialogContent> createState() => _CreateGroupDialogContentState();
}

class _CreateGroupDialogContentState extends State<_CreateGroupDialogContent> {
  late final TextEditingController _nameController;
  late final TextEditingController _descController;
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController();
    _descController = TextEditingController();
  }

  @override
  void dispose() {
    _nameController.dispose();
    _descController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('建立案場'),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: _nameController,
              decoration: const InputDecoration(
                labelText: '案場名稱',
                hintText: '例如：第一溫室',
                border: OutlineInputBorder(),
              ),
              textCapitalization: TextCapitalization.none,
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _descController,
              decoration: const InputDecoration(
                labelText: '描述（選填）',
                hintText: '案場說明',
                border: OutlineInputBorder(),
              ),
              maxLines: 2,
            ),
          ],
        ),
      ),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context), child: const Text('取消')),
        FilledButton(
          onPressed: _isLoading ? null : _onSubmit,
          child: _isLoading
              ? const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(strokeWidth: 2))
              : const Text('建立'),
        ),
      ],
    );
  }

  Future<void> _onSubmit() async {
    final name = _nameController.text.trim();
    if (name.isEmpty) {
      showError(widget.parentContext, '請輸入案場名稱');
      return;
    }
    final authUserId = client.auth.authInfo?.authUserId;
    if (authUserId == null) {
      showError(widget.parentContext, '請先登入');
      return;
    }
    setState(() => _isLoading = true);
    try {
      final group = Group(
        name: name,
        description: _descController.text.trim().isEmpty ? null : _descController.text.trim(),
        authUserId: authUserId,
      );
      final result = await widget.ref.watch(groupServiceProvider).createGroup(group);

      if (!mounted) return;
      if (result?.id != null) {
        widget.ref.invalidate(groupServiceProvider);
        showSuccess(context, '案場建立成功');
        Navigator.pop(context);
      } else {
        showError(context, '建立失敗');
      }
    } catch (e) {
      if (mounted) showError(context, e.toString());
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }
}

// Select Area
Future<void> _showCreateAreaDialog(BuildContext context, WidgetRef ref) async {
  final groups = ref.watch(appGroupsProvider);
  if (groups.isEmpty) {
    showError(context, '請先建立案場');
    return;
  }
  await showDialog(
    context: context,
    builder: (ctx) => _CreateAreaDialogContent(
      parentContext: context,
      ref: ref,
      groups: groups,
    ),
  );
}

class _CreateAreaDialogContent extends StatefulWidget {
  final BuildContext parentContext;
  final WidgetRef ref;
  final List<Group> groups;

  const _CreateAreaDialogContent({
    required this.parentContext,
    required this.ref,
    required this.groups,
  });

  @override
  State<_CreateAreaDialogContent> createState() => _CreateAreaDialogContentState();
}

class _CreateAreaDialogContentState extends State<_CreateAreaDialogContent> {
  late Group _selectedGroup;
  late final TextEditingController _nameController;

  @override
  void initState() {
    super.initState();
    _selectedGroup = widget.groups.first;
    _nameController = TextEditingController();
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('建立區域'),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            DropdownButtonFormField<Group>(
              value: _selectedGroup,
              decoration: const InputDecoration(labelText: '所屬案場', border: OutlineInputBorder()),
              items: widget.groups.map((g) => DropdownMenuItem(value: g, child: Text(g.name))).toList(),
              onChanged: (v) => setState(() => _selectedGroup = v!),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _nameController,
              decoration: const InputDecoration(
                labelText: '區域名稱',
                hintText: '例如：溫室 A、第一排架子',
                border: OutlineInputBorder(),
              ),
              textCapitalization: TextCapitalization.none,
            ),
          ],
        ),
      ),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context), child: const Text('取消')),
        FilledButton(
          onPressed: _onSubmitAddArea,
          child: const Text('建立'),
        ),
      ],
    );
  }

  Future<void> _onSubmitAddArea() async {
    final name = _nameController.text.trim();
    if (name.isEmpty) {
      showError(widget.parentContext, '請輸入區域名稱');
      return;
    }
    final g = _selectedGroup;
    if (g.id == null) {
      showError(widget.parentContext, '請選擇案場');
      return;
    }
    try {
      final area = Area(name: name, groupId: g.id!);
      // final result = await client.group.createArea(area);
      final result = await widget.ref.watch(groupServiceProvider).createArea(area);

      if (!mounted) return;
      if (result != null && result.id != null) {
        widget.ref.invalidate(groupServiceProvider);
        showSuccess(context, '區域建立成功');
        Navigator.pop(context);
      } else {
        showError(context, '建立失敗');
      }
    } catch (e) {
      if (mounted) showError(context, e.toString());
    }
  }
}

Future<void> _showCreateInvitationDialog(BuildContext context, WidgetRef ref) async {
  // final groupsAsync = ref.read(groupServiceProvider);
  // final groups = groupsAsync.value ?? [];
  // if (groups.isEmpty) {
  //   showError(context, '請先建立案場');
  //   return;
  // }
  // Group? selectedGroup = groups.first;
  // var isLoading = false;
  // String? token;

  // await showDialog(
  //   context: context,
  //   builder: (ctx) => StatefulBuilder(
  //     builder: (ctx, setState) => AlertDialog(
  //       title: const Text('產生邀請碼'),
  //       content: SingleChildScrollView(
  //         child: Column(
  //           mainAxisSize: MainAxisSize.min,
  //           crossAxisAlignment: CrossAxisAlignment.stretch,
  //           children: [
  //             if (token == null) ...[
  //               DropdownButtonFormField<Group>(
  //                 value: selectedGroup,
  //                 decoration: const InputDecoration(labelText: '案場', border: OutlineInputBorder()),
  //                 items: groups.map((g) => DropdownMenuItem(value: g, child: Text(g.name))).toList(),
  //                 onChanged: (v) => setState(() => selectedGroup = v),
  //               ),
  //             ] else ...[
  //               const Text('邀請碼（24 小時有效）', style: TextStyle(fontWeight: FontWeight.bold)),
  //               const SizedBox(height: 8),
  //               SelectableText(token!, style: const TextStyle(fontSize: 24, letterSpacing: 4, fontWeight: FontWeight.bold)),
  //               const SizedBox(height: 8),
  //               Text('請分享給受邀者，對方在「兌換邀請碼」輸入即可加入案場', style: TextStyle(fontSize: 12, color: Theme.of(ctx).hintColor)),
  //             ],
  //           ],
  //         ),
  //       ),
  //       actions: [
  //         if (token != null)
  //           TextButton(
  //             onPressed: () => Navigator.pop(ctx),
  //             child: const Text('完成'),
  //           )
  //         else ...[
  //           TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('取消')),
  //           FilledButton(
  //             onPressed: isLoading ? null : () async {
  //               final g = selectedGroup;
  //               if (g?.id == null) {
  //                 showError(context, '請選擇案場');
  //                 return;
  //               }
  //               setState(() => isLoading = true);
  //               try {
  //                 final t = await client.invitation.createInvitation(g!.id!, UserRole.member.name);
  //                 if (!ctx.mounted) return;
  //                 if (t != null && t.isNotEmpty) {
  //                   setState(() {
  //                     token = t;
  //                     isLoading = false;
  //                   });
  //                 } else {
  //                   showError(ctx, '產生失敗（可能無權限，僅 Admin 可產生邀請碼）');
  //                   setState(() => isLoading = false);
  //                 }
  //               } catch (e) {
  //                 if (ctx.mounted) showError(ctx, e.toString());
  //                 setState(() => isLoading = false);
  //               }
  //             },
  //             child: isLoading ? const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(strokeWidth: 2)) : const Text('產生'),
  //           ),
  //         ],
  //       ],
  //     ),
  //   ),
  // );
}

Future<void> _showRedeemInvitationDialog(BuildContext context, WidgetRef ref) async {
  await showDialog(
    context: context,
    builder: (ctx) => _RedeemInvitationDialogContent(
      parentContext: context,
      ref: ref,
    ),
  );
}

class _RedeemInvitationDialogContent extends StatefulWidget {
  final BuildContext parentContext;
  final WidgetRef ref;

  const _RedeemInvitationDialogContent({required this.parentContext, required this.ref});

  @override
  State<_RedeemInvitationDialogContent> createState() => _RedeemInvitationDialogContentState();
}

class _RedeemInvitationDialogContentState extends State<_RedeemInvitationDialogContent> {
  late final TextEditingController _tokenController;
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _tokenController = TextEditingController();
  }

  @override
  void dispose() {
    _tokenController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('兌換邀請碼'),
      content: TextField(
        controller: _tokenController,
        decoration: const InputDecoration(
          labelText: '邀請碼',
          hintText: '輸入 8 碼邀請碼',
          border: OutlineInputBorder(),
        ),
        textCapitalization: TextCapitalization.characters,
        maxLength: 8,
      ),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context), child: const Text('取消')),
        // FilledButton(
        //   onPressed: _isLoading ? null : _onSubmit,
        //   child: _isLoading
        //       ? const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(strokeWidth: 2))
        //       : const Text('兌換'),
        // ),
      ],
    );
  }

  // Future<void> _onSubmit() async {
  //   final token = _tokenController.text.trim().toUpperCase();
  //   if (token.isEmpty || token.length != 8) {
  //     showError(widget.parentContext, '請輸入 8 碼邀請碼');
  //     return;
  //   }
  //   setState(() => _isLoading = true);
  //   try {
  //     final group = await client.invitation.redeemInvitation(token);
  //     if (!mounted) return;
  //     if (group != null) {
  //       widget.ref.invalidate(appGroupsProvider);
  //       showSuccess(context, '已成功加入案場：${group.name}');
  //       Navigator.pop(context);
  //     } else {
  //       showError(context, '兌換失敗（邀請碼可能已過期或已使用）');
  //     }
  //   } catch (e) {
  //     if (mounted) showError(context, e.toString());
  //   } finally {
  //     if (mounted) setState(() => _isLoading = false);
  //   }
  // }
}
