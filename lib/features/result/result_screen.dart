import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:share_plus/share_plus.dart';
import '../../core/models/saju_models.dart';
import '../../core/providers/providers.dart';
import '../../core/ui/widgets/pillar_display.dart';
import '../../core/ui/widgets/app_card.dart';
import '../input/input_screen.dart';

class ResultScreen extends ConsumerStatefulWidget {
  final SajuReading reading;
  final StoredReading? storedReading;

  const ResultScreen({
    super.key,
    required this.reading,
    this.storedReading,
  });

  @override
  ConsumerState<ResultScreen> createState() => _ResultScreenState();
}

class _ResultScreenState extends ConsumerState<ResultScreen> {
  bool _isSaving = false;

  Future<void> _handleSave() async {
    if (widget.storedReading != null) {
      // 이미 저장된 경우
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('이미 저장된 읽기입니다')),
      );
      return;
    }

    setState(() {
      _isSaving = true;
    });

    try {
      final generatorAsync = ref.read(readingGeneratorProvider);
      final generator = await generatorAsync.when(
        data: (gen) => gen,
        loading: () => throw Exception('Generator not ready'),
        error: (e, _) => throw Exception('Generator error: $e'),
      );
      await generator.saveReading(widget.reading);
      
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('저장되었습니다')),
        );
        ref.invalidate(readingsListProvider);
        ref.invalidate(recentReadingsProvider);
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('저장 실패: $e')),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isSaving = false;
        });
      }
    }
  }

  Future<void> _handleShare() async {
    final reading = widget.reading;
    final name = reading.input.name ?? '이름 없음';
    final birthDate = reading.input.birthDate;
    
    final text = '''
사주 풀이 결과

이름: $name
생년월일: ${birthDate.year}-${birthDate.month.toString().padLeft(2, '0')}-${birthDate.day.toString().padLeft(2, '0')}

${reading.outputs.summary.oneLiner}

키워드: ${reading.outputs.summary.keywords.join(', ')}

${reading.outputs.detailSections.personality}

${reading.outputs.detailSections.careerWealth}

${reading.outputs.detailSections.relationships}

${reading.outputs.detailSections.health}

${reading.outputs.detailSections.timing}

${reading.outputs.disclaimer}
''';

    await Share.share(text);
  }

  @override
  Widget build(BuildContext context) {
    final reading = widget.reading;
    final isReadOnly = widget.storedReading != null;

    return Scaffold(
      appBar: AppBar(
        title: const Text('사주 풀이 결과'),
        actions: [
          IconButton(
            icon: const Icon(Icons.share),
            onPressed: _handleShare,
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // 사주 주 표시
            AppCard(
              child: Column(
                children: [
                  Text(
                    '사주',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      PillarDisplay(
                        pillar: reading.yearPillar,
                        label: '년',
                      ),
                      PillarDisplay(
                        pillar: reading.monthPillar,
                        label: '월',
                      ),
                      PillarDisplay(
                        pillar: reading.dayPillar,
                        label: '일',
                      ),
                      if (reading.hourPillar != null)
                        PillarDisplay(
                          pillar: reading.hourPillar!,
                          label: '시',
                        ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            // 요약
            AppCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '요약',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    reading.outputs.summary.oneLiner,
                    style: Theme.of(context).textTheme.bodyLarge,
                  ),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: reading.outputs.summary.keywords.map((keyword) {
                      return Chip(
                        label: Text(keyword),
                        backgroundColor:
                            Theme.of(context).colorScheme.surfaceContainerHighest,
                      );
                    }).toList(),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            // 강점
            AppCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '강점',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                  const SizedBox(height: 8),
                  ...reading.outputs.summary.strengths.map((strength) {
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 4),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text('• '),
                          Expanded(child: Text(strength)),
                        ],
                      ),
                    );
                  }),
                ],
              ),
            ),
            const SizedBox(height: 16),
            // 주의사항
            AppCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '주의사항',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                  const SizedBox(height: 8),
                  ...reading.outputs.summary.risks.map((risk) {
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 4),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text('• '),
                          Expanded(child: Text(risk)),
                        ],
                      ),
                    );
                  }),
                ],
              ),
            ),
            const SizedBox(height: 16),
            // 상세 섹션
            _buildDetailSection(
              context,
              '성향',
              reading.outputs.detailSections.personality,
            ),
            const SizedBox(height: 16),
            _buildDetailSection(
              context,
              '직업/재물',
              reading.outputs.detailSections.careerWealth,
            ),
            const SizedBox(height: 16),
            _buildDetailSection(
              context,
              '인간관계',
              reading.outputs.detailSections.relationships,
            ),
            const SizedBox(height: 16),
            _buildDetailSection(
              context,
              '건강',
              reading.outputs.detailSections.health,
            ),
            const SizedBox(height: 16),
            _buildDetailSection(
              context,
              '타이밍 노트',
              reading.outputs.detailSections.timing,
            ),
            const SizedBox(height: 16),
            // 신뢰도
            if (reading.analysis.confidence.limitations.isNotEmpty)
              AppCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(
                          Icons.info_outline,
                          color: Theme.of(context).colorScheme.primary,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          '참고사항',
                          style: Theme.of(context)
                              .textTheme
                              .titleMedium
                              ?.copyWith(
                                fontWeight: FontWeight.bold,
                              ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      reading.analysis.confidence.limitations,
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey[700],
                      ),
                    ),
                  ],
                ),
              ),
            const SizedBox(height: 16),
            // 면책 조항
            AppCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '면책 조항',
                    style: Theme.of(context).textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    reading.outputs.disclaimer,
                    style: TextStyle(
                      fontSize: 11,
                      color: Colors.grey[600],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            // 액션 버튼
            if (!isReadOnly)
              FilledButton.icon(
                onPressed: _isSaving ? null : _handleSave,
                icon: _isSaving
                    ? const SizedBox(
                        width: 16,
                        height: 16,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Icon(Icons.save),
                label: Text(_isSaving ? '저장 중...' : '저장하기'),
                style: FilledButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
              ),
            const SizedBox(height: 8),
            OutlinedButton.icon(
              onPressed: () {
                Navigator.of(context).pushAndRemoveUntil(
                  MaterialPageRoute(builder: (_) => const InputScreen()),
                  (route) => route.isFirst,
                );
              },
              icon: const Icon(Icons.add),
              label: const Text('새 사주 풀이'),
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailSection(BuildContext context, String title, String content) {
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
          ),
          const SizedBox(height: 8),
          Text(content),
        ],
      ),
    );
  }
}

