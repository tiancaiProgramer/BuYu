// Community maintenance and new features: tiancaiProgramer.
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_tabler_icons/flutter_tabler_icons.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../common/github_updates.dart';

class FeedbackTile extends StatelessWidget {
  const FeedbackTile({super.key});

  static const _link = '${GitHubUpdates.repository}/issues/new/choose';

  Future<void> _open(BuildContext context) async {
    try {
      if (await launchUrl(Uri.parse(_link),
          mode: LaunchMode.externalApplication)) {
        return;
      }
    } catch (_) {
      // Some devices have no handler for external links.
    }
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: const Text('无法打开 GitHub，请复制链接后用浏览器打开'),
      action: SnackBarAction(
        label: '复制链接',
        onPressed: () => Clipboard.setData(const ClipboardData(text: _link)),
      ),
    ));
  }

  @override
  Widget build(BuildContext context) => ListTile(
        title: Text('问题反馈与建议', style: TextStyle(fontSize: 30.sp)),
        subtitle: const Text('GitHub Issues'),
        trailing: Icon(TablerIcons.chevron_right, size: 42.w),
        onTap: () => _open(context),
      );
}
