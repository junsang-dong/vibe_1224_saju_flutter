import 'package:flutter/material.dart';
import '../../models/saju_models.dart';

/// 사주 주(柱) 표시 위젯
class PillarDisplay extends StatelessWidget {
  final Pillar pillar;
  final String label;

  const PillarDisplay({
    super.key,
    required this.pillar,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          label,
          style: Theme.of(context).textTheme.labelSmall,
        ),
        const SizedBox(height: 4),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.surfaceContainerHighest,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Text(
            _getStemName(pillar.stem) + _getBranchName(pillar.branch),
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
          ),
        ),
      ],
    );
  }

  String _getStemName(HeavenlyStem stem) {
    const names = ['갑', '을', '병', '정', '무', '기', '경', '신', '임', '계'];
    return names[stem.index];
  }

  String _getBranchName(EarthlyBranch branch) {
    const names = [
      '자',
      '축',
      '인',
      '묘',
      '진',
      '사',
      '오',
      '미',
      '신',
      '유',
      '술',
      '해'
    ];
    return names[branch.index];
  }
}

