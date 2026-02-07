# Monostrike - 숫자야구 게임

## 프로젝트 개요

4자리 숫자를 맞추는 숫자야구(Bulls and Cows) Flutter 앱.
중복 없는 4자리 숫자를 추측하여 스트라이크/볼 힌트를 기반으로 정답을 찾는 게임.

## 기술 스택

- **프레임워크**: Flutter (Dart SDK ^3.10.8)
- **상태관리**: flutter_riverpod
- **폰트**: google_fonts (Playfair Display)
- **저장소**: shared_preferences
- **배포**: GitHub Pages (Flutter Web)

## 프로젝트 구조

```
lib/
├── main.dart              # 앱 진입점
├── app.dart               # MaterialApp 설정, 라우팅
├── logic/
│   └── game_engine.dart   # 게임 핵심 로직 (숫자 생성, 입력 검증, 판정)
├── models/
│   ├── game.dart          # 게임 상태 모델
│   ├── guess_result.dart  # 추측 결과 모델
│   └── game_history.dart  # 게임 히스토리 모델
├── screens/
│   ├── home_screen.dart   # 홈 화면
│   ├── game_screen.dart   # 게임 플레이 화면
│   └── result_screen.dart # 결과 화면
├── theme/
│   └── app_theme.dart     # 앱 테마 (모노톤 흑백 디자인)
└── widgets/
    ├── digit_box.dart     # 숫자 표시 박스
    ├── guess_row.dart     # 추측 기록 행
    └── number_pad.dart    # 숫자 입력 패드
```

## 게임 규칙

- 4자리 숫자 (각 자릿수 중복 불가)
- **스트라이크**: 숫자와 위치 모두 일치
- **볼**: 숫자는 있지만 위치가 다름
- **아웃**: 일치하는 숫자 없음
- 4스트라이크 = 정답

## 라우팅

- `/` - 홈 화면
- `/game` - 게임 화면
- `/result` - 결과 화면

## 빌드 및 실행

```bash
flutter pub get          # 의존성 설치
flutter run              # 앱 실행
flutter build web        # 웹 빌드
flutter analyze          # 정적 분석
flutter test             # 테스트 실행
```

## 디자인 컨벤션

- 모노톤 흑백 테마 (배경 #F5F5F5, 텍스트 #1A1A1A)
- Playfair Display 폰트 사용
- Material 3 디자인 시스템
- 라운드 모서리 8px 버튼 스타일

## 코드 컨벤션

- `flutter_lints` 린트 규칙 적용
- 모델 클래스에 `copyWith` 패턴 사용
- 게임 로직은 `GameEngine` 정적 메서드로 분리
- 위젯은 `const` 생성자 권장
