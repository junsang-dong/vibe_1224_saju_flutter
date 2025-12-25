# 사주 포켓 (Saju Pocket)

한국의 사주, 명리학 이론에 기반한 개인 사주와 운세를 풀이해주는 Flutter 모바일 앱 MVP입니다.

## 📱 주요 기능

### ✅ 구현 완료된 기능

- **온보딩 화면**: 면책 조항 및 개인정보 처리 동의
- **홈 화면**: 사주 풀이 시작 버튼, 최근 읽기 미리보기 (최대 3개)
- **입력 화면**: 
  - 생년월일시 입력 (이름/별명 선택)
  - 양력/음력 선택 (음력 선택 시 윤달 옵션)
  - 생시 입력 (시간 모름 옵션)
  - 성별 선택
  - 출력 스타일 선택 (간결/균형/상세)
- **결과 화면**: 
  - 사주 주(柱) 표시 (년/월/일/시)
  - 요약 (한 줄 요약, 키워드, 강점, 주의사항)
  - 상세 섹션 (성향, 직업/재물, 인간관계, 건강, 타이밍 노트)
  - 신뢰도 및 제한사항 표시
  - 면책 조항 표시
- **저장 기능**: 사주 풀이 결과를 로컬에 저장
- **히스토리 화면**: 저장된 읽기 목록 조회, 상세 보기, 삭제 (스와이프)
- **설정 화면**: 
  - 기본 출력 스타일 설정
  - 면책 조항 및 개인정보 처리 방침 확인
  - 데이터 초기화
  - 앱 버전 표시
- **공유 기능**: 사주 풀이 결과를 텍스트로 공유
- **오프라인 작동**: 모든 기능이 오프라인에서 작동 (서버 연결 불필요)

## 🛠 기술 스택

- **Flutter** (stable channel)
- **Dart 3**
- **상태 관리**: Riverpod (flutter_riverpod)
- **네비게이션**: go_router
- **로컬 스토리지**: Hive (JSON 문자열로 직렬화)
- **직렬화**: freezed + json_serializable
- **린트**: flutter_lints
- **공유**: share_plus
- **유틸리티**: uuid, timezone, package_info_plus

## 📁 프로젝트 구조

```
lib/
  app/                    # 앱 레벨 설정
    router/              # 라우팅 설정 (go_router)
    theme/               # 테마 설정
  core/                  # 핵심 기능
    models/              # 데이터 모델 (freezed + json_serializable)
      - saju_models.dart      # 사주 관련 모델
      - app_settings.dart     # 앱 설정 모델
    storage/             # Hive 스토리지 및 리포지토리
      - hive_service.dart     # Hive 초기화 및 유틸리티
      - readings_repository.dart  # 사주 읽기 저장소
      - settings_repository.dart  # 설정 저장소
    saju_engine/         # 사주 계산 엔진
      - saju_engine.dart           # 엔진 인터페이스
      - placeholder_saju_engine.dart # 플레이스홀더 엔진 (현재 사용)
      - future_real_saju_engine.dart # 실제 엔진 스텁 (향후 구현)
      - text_generator.dart         # 텍스트 생성기
    providers/           # Riverpod 프로바이더
      - providers.dart
    ui/                  # 공통 UI 위젯
      - widgets/
        - app_card.dart        # 재사용 가능한 카드
        - pillar_display.dart   # 사주 주 표시 위젯
  features/              # 기능별 화면
    onboarding/          # 온보딩 화면
    home/                # 홈 화면
    input/                # 입력 화면
    result/               # 결과 화면
    history/              # 히스토리 화면
    settings/             # 설정 화면
test/                    # 테스트
  core/
    saju_engine/         # 엔진 테스트
    storage/             # 저장소 테스트
```

## 🚀 설치 및 실행

### 사전 요구사항

- Flutter SDK (stable channel)
- Dart 3
- iOS 개발: Xcode 15.4 이상
- Android 개발: Android Studio

### 설치

1. 저장소 클론:
```bash
git clone https://github.com/junsang-dong/vibe_1224_saju_flutter.git
cd vibe_1224_saju_flutter
```

2. 의존성 설치:
```bash
flutter pub get
```

3. 코드 생성 (freezed, json_serializable):
```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

### 실행

```bash
# iOS 시뮬레이터
flutter run -d ios

# Android 에뮬레이터
flutter run -d android

# 특정 디바이스
flutter devices  # 사용 가능한 디바이스 목록
flutter run -d <device-id>
```

## 🏗 아키텍처

### 상태 관리

Riverpod을 사용하여 전역 상태를 관리합니다:
- `settingsProvider`: 앱 설정 (FutureProvider)
- `readingsListProvider`: 저장된 읽기 목록 (FutureProvider)
- `recentReadingsProvider`: 최근 읽기 (최대 3개, FutureProvider)
- `sajuEngineProvider`: 사주 계산 엔진 (Provider)
- `readingGeneratorProvider`: 읽기 생성기 (FutureProvider)
- `readingsRepositoryProvider`: 읽기 저장소 (FutureProvider)
- `settingsRepositoryProvider`: 설정 저장소 (FutureProvider)

### 사주 엔진

현재는 **플레이스홀더 엔진**을 사용합니다:
- 결정론적(deterministic) 알고리즘
- 생년월일시를 기반으로 간단한 해시/모듈로 연산
- 오행(五行) 계산
- 십신(十神) 플레이스홀더 계산
- 상충(相衝) 검사
- 실제 명리학 계산과는 다를 수 있음
- 나중에 `FutureRealSajuEngine`으로 교체 가능

### 데이터 저장

- Hive를 사용하여 로컬에 저장
- JSON 문자열로 직렬화하여 저장 (freezed 클래스 호환성)
- 서버로 데이터 전송 없음
- 앱 삭제 시 모든 데이터 삭제
- 데이터 초기화 기능 제공

### 텍스트 생성

- 템플릿 기반 한국어 텍스트 생성
- 오프라인 작동 (AI 호출 없음)
- 출력 스타일에 따라 길이 조절:
  - 간결: 1-2줄
  - 균형: 3-5줄
  - 상세: 6-10줄

## 🧪 테스트

```bash
# 모든 테스트 실행
flutter test

# 특정 테스트 실행
flutter test test/core/saju_engine/placeholder_saju_engine_test.dart
flutter test test/core/storage/readings_repository_test.dart
```

### 테스트 커버리지

- 사주 엔진: 결정론적 동작 테스트
- 저장소: 저장/읽기/삭제 테스트

## 📦 빌드

### iOS

```bash
flutter build ios
```

### Android

```bash
flutter build apk        # APK
flutter build appbundle  # AAB (Play Store)
```

## ⚠️ 면책 조항

본 앱은 참고용이며, 중요한 의사결정의 근거가 되지 않습니다. 

**현재 버전의 제한사항:**
- 플레이스홀더 엔진을 사용하며, 실제 명리학 계산과는 다를 수 있습니다
- 음력 변환 및 절기 계산이 정확하지 않을 수 있습니다
- 생시 정보가 없으면 시주가 제외되어 정확도가 낮아집니다

의료, 법률, 재정 등 중요한 결정은 전문가의 조언을 구하시기 바랍니다.

## 🔒 개인정보 처리

- 모든 데이터는 기기 내부에만 저장됩니다
- 서버로 데이터가 전송되지 않습니다
- 외부 서비스와의 연동이 없습니다
- 앱 삭제 시 모든 데이터가 함께 삭제됩니다
- 데이터 초기화 기능을 통해 언제든지 저장된 정보를 삭제할 수 있습니다

## 🐛 알려진 이슈 및 해결 사항

### 해결된 이슈

1. **Hive 박스 초기화 오류**: Repository Provider를 FutureProvider로 변경하여 비동기 초기화 처리
2. **MaterialLocalizations 오류**: DatePickerDialog를 위해 MaterialLocalizations 추가
3. **Hive 저장 오류**: freezed 클래스를 JSON 문자열로 변환하여 저장하도록 수정

## 📋 향후 계획

- [ ] 실제 명리학 계산 엔진 구현
- [ ] 음력/양력 정확한 변환 (절기 기준)
- [ ] 절기 기준 월주 계산
- [ ] 대운/세운 계산
- [ ] IAP 구독 기능
- [ ] 클라우드 동기화 (선택적)
- [ ] 컨텐츠 팩 추가
- [ ] 다국어 지원 (현재 한국어만)
- [ ] 다크 모드 지원
- [ ] 애니메이션 개선

## 📝 개발 노트

### 주요 기술적 결정

1. **Hive + JSON 직렬화**: freezed 클래스를 Hive에 저장하기 위해 JSON 문자열로 변환
2. **FutureProvider 사용**: 비동기 초기화가 필요한 Repository를 FutureProvider로 구현
3. **플레이스홀더 엔진**: 실제 명리학 계산 대신 결정론적 알고리즘 사용 (향후 교체 가능)
4. **템플릿 기반 텍스트**: AI 없이 오프라인에서 작동하는 텍스트 생성

### 코드 생성

프로젝트는 freezed와 json_serializable을 사용하므로, 코드 변경 후 다음 명령을 실행해야 합니다:

```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

## 📄 라이선스

이 프로젝트는 MVP 버전입니다.

## 🤝 기여

이슈 및 개선 사항은 [GitHub Issues](https://github.com/junsang-dong/vibe_1224_saju_flutter/issues)를 통해 제안해주세요.

## 📞 연락처

프로젝트 관련 문의사항은 GitHub Issues를 통해 남겨주세요.

---

**버전**: 1.0.0  
**최종 업데이트**: 2025년 1월
