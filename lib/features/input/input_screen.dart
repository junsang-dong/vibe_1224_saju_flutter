import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/models/saju_models.dart';
import '../../core/providers/providers.dart';
import '../result/result_screen.dart';

class InputScreen extends ConsumerStatefulWidget {
  const InputScreen({super.key});

  @override
  ConsumerState<InputScreen> createState() => _InputScreenState();
}

class _InputScreenState extends ConsumerState<InputScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  DateTime? _birthDate;
  TimeOfDay? _birthTime;
  bool _timeUnknown = true;
  CalendarType _calendarType = CalendarType.solar;
  bool _isLeapMonth = false;
  Sex _sex = Sex.male;
  OutputStyle _outputStyle = OutputStyle.balanced;
  bool _consentAccepted = false;

  @override
  void initState() {
    super.initState();
    // 설정에서 기본 출력 스타일 가져오기
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final settingsAsync = ref.read(settingsProvider);
      settingsAsync.whenData((settings) {
        setState(() {
          _outputStyle = settings.defaultOutputStyle;
        });
      });
    });
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  Future<void> _selectDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _birthDate ?? DateTime.now(),
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
      locale: const Locale('ko', 'KR'),
    );
    if (picked != null) {
      setState(() {
        _birthDate = picked;
      });
    }
  }

  Future<void> _selectTime() async {
    final picked = await showTimePicker(
      context: context,
      initialTime: _birthTime ?? TimeOfDay.now(),
    );
    if (picked != null) {
      setState(() {
        _birthTime = picked;
        _timeUnknown = false;
      });
    }
  }

  Future<void> _handleGenerate() async {
    if (!_formKey.currentState!.validate()) return;
    if (_birthDate == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('생년월일을 선택해주세요')),
      );
      return;
    }
    if (!_consentAccepted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('면책 조항에 동의해주세요')),
      );
      return;
    }

    final input = SajuInput(
      name: _nameController.text.isEmpty ? null : _nameController.text,
      birthDate: _birthDate!,
      birthTime: _timeUnknown || _birthTime == null
          ? null
          : DateTime(
              _birthDate!.year,
              _birthDate!.month,
              _birthDate!.day,
              _birthTime!.hour,
              _birthTime!.minute,
            ),
      timeAccuracy:
          _timeUnknown ? TimeAccuracy.unknown : TimeAccuracy.exact,
      calendarType: _calendarType,
      isLeapMonth: _isLeapMonth,
      sex: _sex,
      outputStyle: _outputStyle,
      consentAccepted: _consentAccepted,
    );

    final generatorAsync = ref.read(readingGeneratorProvider);
    final generator = await generatorAsync.when(
      data: (gen) => gen,
      loading: () => throw Exception('Generator not ready'),
      error: (e, _) => throw Exception('Generator error: $e'),
    );
    final reading = generator.generate(input);

    if (!mounted) return;
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(
        builder: (_) => ResultScreen(reading: reading),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('사주 입력'),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            TextFormField(
              controller: _nameController,
              decoration: const InputDecoration(
                labelText: '이름/별명 (선택)',
                hintText: '입력하지 않아도 됩니다',
              ),
            ),
            const SizedBox(height: 16),
            // 생년월일
            InkWell(
              onTap: _selectDate,
              child: InputDecorator(
                decoration: const InputDecoration(
                  labelText: '생년월일 *',
                  suffixIcon: Icon(Icons.calendar_today),
                ),
                child: Text(
                  _birthDate == null
                      ? '선택해주세요'
                      : '${_birthDate!.year}-${_birthDate!.month.toString().padLeft(2, '0')}-${_birthDate!.day.toString().padLeft(2, '0')}',
                ),
              ),
            ),
            const SizedBox(height: 16),
            // 달력 유형
            SegmentedButton<CalendarType>(
              segments: const [
                ButtonSegment(
                  value: CalendarType.solar,
                  label: Text('양력'),
                ),
                ButtonSegment(
                  value: CalendarType.lunar,
                  label: Text('음력'),
                ),
              ],
              selected: {_calendarType},
              onSelectionChanged: (Set<CalendarType> newSelection) {
                setState(() {
                  _calendarType = newSelection.first;
                });
              },
            ),
            if (_calendarType == CalendarType.lunar) ...[
              const SizedBox(height: 16),
              CheckboxListTile(
                title: const Text('윤달'),
                value: _isLeapMonth,
                onChanged: (value) {
                  setState(() {
                    _isLeapMonth = value ?? false;
                  });
                },
              ),
            ],
            const SizedBox(height: 16),
            // 생시
            Row(
              children: [
                Expanded(
                  child: InkWell(
                    onTap: _timeUnknown ? null : _selectTime,
                    child: InputDecorator(
                      decoration: InputDecoration(
                        labelText: '생시 (선택)',
                        suffixIcon: const Icon(Icons.access_time),
                        enabled: !_timeUnknown,
                      ),
                      child: Text(
                        _birthTime == null
                            ? '선택해주세요'
                            : '${_birthTime!.hour.toString().padLeft(2, '0')}:${_birthTime!.minute.toString().padLeft(2, '0')}',
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Switch(
                  value: _timeUnknown,
                  onChanged: (value) {
                    setState(() {
                      _timeUnknown = value;
                      if (value) {
                        _birthTime = null;
                      }
                    });
                  },
                ),
                const Text('시간 모름'),
              ],
            ),
            const SizedBox(height: 16),
            // 성별
            SegmentedButton<Sex>(
              segments: const [
                ButtonSegment(
                  value: Sex.male,
                  label: Text('남성'),
                ),
                ButtonSegment(
                  value: Sex.female,
                  label: Text('여성'),
                ),
              ],
              selected: {_sex},
              onSelectionChanged: (Set<Sex> newSelection) {
                setState(() {
                  _sex = newSelection.first;
                });
              },
            ),
            const SizedBox(height: 24),
            // 출력 스타일
            Text(
              '출력 스타일',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            SegmentedButton<OutputStyle>(
              segments: const [
                ButtonSegment(
                  value: OutputStyle.concise,
                  label: Text('간결'),
                ),
                ButtonSegment(
                  value: OutputStyle.balanced,
                  label: Text('균형'),
                ),
                ButtonSegment(
                  value: OutputStyle.detailed,
                  label: Text('상세'),
                ),
              ],
              selected: {_outputStyle},
              onSelectionChanged: (Set<OutputStyle> newSelection) {
                setState(() {
                  _outputStyle = newSelection.first;
                });
              },
            ),
            const SizedBox(height: 24),
            // 동의 체크박스
            CheckboxListTile(
              title: const Text('면책 조항에 동의합니다'),
              subtitle: const Text(
                '사주/운세는 참고용이며, 중요한 의사결정의 근거가 되지 않습니다.',
                style: TextStyle(fontSize: 12),
              ),
              value: _consentAccepted,
              onChanged: (value) {
                setState(() {
                  _consentAccepted = value ?? false;
                });
              },
            ),
            const SizedBox(height: 32),
            FilledButton(
              onPressed: _handleGenerate,
              style: FilledButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16),
              ),
              child: const Text('사주 풀이하기'),
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}

