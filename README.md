# 사주 포켓 (Saju Pocket)

한국의 사주, 명리학 이론에 기반한 개인 사주와 운세를 풀이해주는 Flutter 모바일 앱 MVP입니다.

## 주요 기능

- **사주 입력**: 생년월일시를 입력하여 사주를 생성
- **사주 풀이**: 년/월/일/시 주(柱) 기반 분석 및 운세 제공
- **읽기 저장**: 생성된 사주 읽기를 저장하고 관리
- **히스토리**: 저장된 읽기 목록 조회 및 삭제
- **공유**: 사주 풀이 결과를 텍스트로 공유
- **오프라인 작동**: 모든 기능이 오프라인에서 작동

## 기술 스택

- **Flutter** (stable channel)
- **Dart 3**
- **상태 관리**: Riverpod (flutter_riverpod)
- **네비게이션**: go_router
- **로컬 스토리지**: Hive
- **직렬화**: freezed + json_serializable
- **린트**: flutter_lints

## 프로젝트 구조

```
lib/
  app/                    # 앱 레벨 설정
    router/              # 라우팅 설정
    theme/               # 테마 설정
  core/                  # 핵심 기능
    models/              # 데이터 모델 (freezed)
    storage/             # Hive 스토리지 및 리포지토리
    saju_engine/         # 사주 계산 엔진
    providers/           # Riverpod 프로바이더
    ui/                  # 공통 UI 위젯
  features/              # 기능별 화면
    onboarding/          # 온보딩 화면
    home/                # 홈 화면
    input/                # 입력 화면
    result/               # 결과 화면
    history/              # 히스토리 화면
    settings/             # 설정 화면
test/                    # 테스트
```

## 설치 및 실행

### 사전 요구사항

- Flutter SDK (stable channel)
- Dart 3
- iOS 개발: Xcode
- Android 개발: Android Studio

### 설치

1. 저장소 클론:
```bash
git clone <repository-url>
cd saju_pocket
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

## 아키텍처

### 상태 관리

Riverpod을 사용하여 전역 상태를 관리합니다:
- `settingsProvider`: 앱 설정
- `readingsListProvider`: 저장된 읽기 목록
- `sajuEngineProvider`: 사주 계산 엔진
- `readingGeneratorProvider`: 읽기 생성기

### 사주 엔진

현재는 **플레이스홀더 엔진**을 사용합니다:
- 결정론적(deterministic) 알고리즘
- 실제 명리학 계산과는 다를 수 있음
- 나중에 `FutureRealSajuEngine`으로 교체 가능

### 데이터 저장

- Hive를 사용하여 로컬에 저장
- 서버로 데이터 전송 없음
- 앱 삭제 시 모든 데이터 삭제

## 테스트

```bash
# 모든 테스트 실행
flutter test

# 특정 테스트 실행
flutter test test/core/saju_engine/placeholder_saju_engine_test.dart
```

## 빌드

### iOS

```bash
flutter build ios
```

### Android

```bash
flutter build apk        # APK
flutter build appbundle  # AAB (Play Store)
```

## 면책 조항

본 앱은 참고용이며, 중요한 의사결정의 근거가 되지 않습니다. 현재 버전은 플레이스홀더 엔진을 사용하며, 실제 명리학 계산과는 다를 수 있습니다.

## 개인정보 처리

- 모든 데이터는 기기 내부에만 저장됩니다
- 서버로 데이터가 전송되지 않습니다
- 외부 서비스와의 연동이 없습니다

## 향후 계획

- [ ] 실제 명리학 계산 엔진 구현
- [ ] 음력/양력 정확한 변환
- [ ] 절기 기준 월주 계산
- [ ] 대운/세운 계산
- [ ] IAP 구독 기능
- [ ] 클라우드 동기화
- [ ] 컨텐츠 팩 추가

## 라이선스

이 프로젝트는 MVP 버전입니다.

## 기여

이슈 및 개선 사항은 이슈 트래커를 통해 제안해주세요.
