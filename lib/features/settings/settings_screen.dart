import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:package_info_plus/package_info_plus.dart';
import '../../core/models/saju_models.dart';
import '../../core/providers/providers.dart';
import '../../core/storage/hive_service.dart';

class SettingsScreen extends ConsumerStatefulWidget {
  const SettingsScreen({super.key});

  @override
  ConsumerState<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends ConsumerState<SettingsScreen> {
  String? _appVersion;

  @override
  void initState() {
    super.initState();
    _loadAppVersion();
  }

  Future<void> _loadAppVersion() async {
    try {
      final packageInfo = await PackageInfo.fromPlatform();
      setState(() {
        _appVersion = packageInfo.version;
      });
    } catch (e) {
      // 무시
    }
  }

  Future<void> _handleResetData() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('데이터 초기화'),
        content: const Text('모든 저장된 읽기와 설정이 삭제됩니다.\n이 작업은 되돌릴 수 없습니다.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('취소'),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(true),
            style: TextButton.styleFrom(foregroundColor: Colors.red),
            child: const Text('삭제'),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      await HiveService.clearAll();
      ref.invalidate(readingsListProvider);
      ref.invalidate(recentReadingsProvider);
      ref.invalidate(settingsProvider);

      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text('모든 데이터가 삭제되었습니다')));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final settingsAsync = ref.watch(settingsProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('설정')),
      body: ListView(
        children: [
          settingsAsync.when(
            data: (settings) => Column(
              children: [
                ListTile(
                  title: const Text('기본 출력 스타일'),
                  subtitle: Text(_getStyleName(settings.defaultOutputStyle)),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () {
                    _showStyleDialog(context, settings.defaultOutputStyle);
                  },
                ),
                const Divider(),
              ],
            ),
            loading: () => const ListTile(
              title: Text('기본 출력 스타일'),
              trailing: CircularProgressIndicator(),
            ),
            error: (_, _) => const SizedBox(),
          ),
          ListTile(
            title: const Text('면책 조항'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {
              _showDisclaimer(context);
            },
          ),
          const Divider(),
          ListTile(
            title: const Text('개인정보 처리 방침'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {
              _showPrivacy(context);
            },
          ),
          const Divider(),
          ListTile(
            title: const Text('데이터 초기화'),
            subtitle: const Text('모든 저장된 읽기와 설정 삭제'),
            trailing: const Icon(Icons.delete_outline),
            onTap: _handleResetData,
          ),
          const Divider(),
          if (_appVersion != null)
            ListTile(title: const Text('앱 버전'), subtitle: Text(_appVersion!)),
        ],
      ),
    );
  }

  String _getStyleName(OutputStyle style) {
    switch (style) {
      case OutputStyle.concise:
        return '간결';
      case OutputStyle.balanced:
        return '균형';
      case OutputStyle.detailed:
        return '상세';
    }
  }

  void _showStyleDialog(BuildContext context, OutputStyle currentStyle) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('기본 출력 스타일 선택'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            RadioListTile<OutputStyle>(
              title: const Text('간결'),
              subtitle: const Text('1-2줄로 간단히 표시'),
              value: OutputStyle.concise,
              groupValue: currentStyle,
              onChanged: (value) async {
                if (value != null) {
                  await _updateStyle(value);
                  if (context.mounted) {
                    Navigator.of(context).pop();
                  }
                }
              },
            ),
            RadioListTile<OutputStyle>(
              title: const Text('균형'),
              subtitle: const Text('3-5줄로 적절히 표시'),
              value: OutputStyle.balanced,
              groupValue: currentStyle,
              onChanged: (value) async {
                if (value != null) {
                  await _updateStyle(value);
                  if (context.mounted) {
                    Navigator.of(context).pop();
                  }
                }
              },
            ),
            RadioListTile<OutputStyle>(
              title: const Text('상세'),
              subtitle: const Text('6-10줄로 자세히 표시'),
              value: OutputStyle.detailed,
              groupValue: currentStyle,
              onChanged: (value) async {
                if (value != null) {
                  await _updateStyle(value);
                  if (context.mounted) {
                    Navigator.of(context).pop();
                  }
                }
              },
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _updateStyle(OutputStyle style) async {
    final settingsRepoAsync = ref.read(settingsRepositoryProvider);
    await settingsRepoAsync.when(
      data: (settingsRepo) async {
        await settingsRepo.setDefaultOutputStyle(style);
        ref.invalidate(settingsProvider);
      },
      loading: () async {},
      error: (_, __) async {},
    );
  }

  void _showDisclaimer(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('면책 조항'),
        content: const SingleChildScrollView(
          child: Text(
            '본 사주 풀이는 참고용이며, 중요한 의사결정의 근거가 되지 않습니다.\n\n'
            '현재 버전은 플레이스홀더 엔진을 사용하며, 실제 명리학 계산과는 다를 수 있습니다.\n\n'
            '의료, 법률, 재정 등 중요한 결정은 전문가의 조언을 구하시기 바랍니다.\n\n'
            '본 앱은 오락 및 참고 목적으로만 사용하시기 바랍니다.',
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('확인'),
          ),
        ],
      ),
    );
  }

  void _showPrivacy(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('개인정보 처리 방침'),
        content: const SingleChildScrollView(
          child: Text(
            '사주 포켓은 사용자의 개인정보를 수집하거나 서버로 전송하지 않습니다.\n\n'
            '입력하신 생년월일시 정보는 기기 내부에만 저장되며, 앱을 삭제하면 모든 데이터가 함께 삭제됩니다.\n\n'
            '외부 서비스와의 연동이나 데이터 공유는 이루어지지 않습니다.\n\n'
            '데이터 초기화 기능을 통해 언제든지 저장된 정보를 삭제할 수 있습니다.',
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('확인'),
          ),
        ],
      ),
    );
  }
}
