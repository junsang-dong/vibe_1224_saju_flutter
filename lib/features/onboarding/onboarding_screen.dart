import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../core/providers/providers.dart';

class OnboardingScreen extends ConsumerStatefulWidget {
  const OnboardingScreen({super.key});

  @override
  ConsumerState<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends ConsumerState<OnboardingScreen> {
  bool _acceptedDisclaimer = false;
  bool _acceptedPrivacy = false;

  bool get _canContinue => _acceptedDisclaimer && _acceptedPrivacy;

  Future<void> _handleContinue() async {
    if (!_canContinue) return;

    final settingsRepoAsync = ref.read(settingsRepositoryProvider);
    await settingsRepoAsync.when(
      data: (settingsRepo) async {
        await settingsRepo.setOnboardingCompleted(true);
      },
      loading: () async {
        // 로딩 중이면 잠시 대기
        await Future.delayed(const Duration(milliseconds: 100));
        final repoAsync = ref.read(settingsRepositoryProvider);
        await repoAsync.when(
          data: (settingsRepo) async {
            await settingsRepo.setOnboardingCompleted(true);
          },
          loading: () async {},
          error: (_, __) async {},
        );
      },
      error: (_, __) async {},
    );
    
    if (mounted) {
      // 설정 새로고침
      ref.invalidate(settingsProvider);
      // 홈 화면으로 이동
      context.go('/');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Spacer(),
              Icon(
                Icons.auto_awesome,
                size: 80,
                color: Theme.of(context).colorScheme.primary,
              ),
              const SizedBox(height: 24),
              Text(
                '사주 포켓',
                style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              Text(
                '생년월일시를 입력하면\n개인 사주와 운세를 풀이해드립니다',
                style: Theme.of(context).textTheme.bodyLarge,
                textAlign: TextAlign.center,
              ),
              const Spacer(),
              const SizedBox(height: 32),
              _buildCheckbox(
                value: _acceptedDisclaimer,
                onChanged: (value) {
                  setState(() {
                    _acceptedDisclaimer = value ?? false;
                  });
                },
                title: '면책 조항 동의',
                subtitle:
                    '사주/운세는 참고용이며, 중요한 의사결정의 근거가 되지 않습니다.',
              ),
              const SizedBox(height: 16),
              _buildCheckbox(
                value: _acceptedPrivacy,
                onChanged: (value) {
                  setState(() {
                    _acceptedPrivacy = value ?? false;
                  });
                },
                title: '개인정보 처리 동의',
                subtitle:
                    '모든 데이터는 기기에만 저장되며 서버로 전송되지 않습니다.',
              ),
              const SizedBox(height: 32),
              FilledButton(
                onPressed: _canContinue ? _handleContinue : null,
                style: FilledButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
                child: const Text('시작하기'),
              ),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCheckbox({
    required bool value,
    required ValueChanged<bool?> onChanged,
    required String title,
    required String subtitle,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Checkbox(
          value: value,
          onChanged: onChanged,
        ),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                subtitle,
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey[600],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

