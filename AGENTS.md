# PROJECT KNOWLEDGE BASE

**Generated:** Sat Feb 7 2026
**Commit:** HEAD
**Branch:** main

## OVERVIEW
Flutter 숫자야구(Bulls and Cows) 게임. 중복 없는 4자리 숫자를 추측하여 스트라이크/볼 힌트로 정답을 맞추는 앱.

## STRUCTURE
```
./
├── lib/
│   ├── main.dart              # 앱 진입점
│   ├── app.dart               # MaterialApp, 라우팅
│   ├── logic/
│   │   └── game_engine.dart   # 게임 로직 (숫자 생성, 판정)
│   ├── models/
│   │   ├── game.dart         # 게임 상태
│   │   ├── guess_result.dart  # 추측 결과
│   │   └── game_history.dart # 게임 기록
│   ├── screens/
│   │   ├── home_screen.dart   # 홈
│   │   ├── game_screen.dart   # 게임 플레이 (200줄)
│   │   └── result_screen.dart # 결과
│   ├── theme/
│   │   └── app_theme.dart    # 모노톤 흑백 테마
│   └── widgets/
│       ├── digit_box.dart     # 숫자 박스
│       ├── guess_row.dart     # 기록 행
│       └── number_pad.dart   # 숫자 패드 (152줄)
├── pubspec.yaml             # 의존성: flutter_riverpod, google_fonts, shared_preferences, flutter_vibrate
├── analysis_options.yaml     # flutter_lints (기본 설정)
└── CLAUDE.md               # 한국어 프로젝트 문서
```

## WHERE TO LOOK
| Task | Location | Notes |
|------|----------|-------|
| 진입점 | lib/main.dart, lib/app.dart | MaterialApp 설정 |
| 게임 로직 | lib/logic/game_engine.dart | GameEngine 정적 메서드 |
| 상태 모델 | lib/models/ | copyWith 패턴 사용 |
| UI 화면 | lib/screens/ | StatefulWidget 기반 |
| 재사용 위젯 | lib/widgets/ | StatelessWidget |
| 테마 | lib/theme/app_theme.dart | 모노톤 #F5F5F5/#1A1A1A |

## CODE MAP
(N/A - LSP 미지원, 소스 파일 수 적음)

## CONVENTIONS
- 모델 클래스에 `copyWith` 패턴 사용
- 게임 로직은 `GameEngine` 정적 메서드로 분리
- 위젯은 `const` 생성자 권장
- 한국어 UI 텍스트 사용
- Material 3 디자인 시스템

## ANTI-PATTERNS (THIS PROJECT)
(N/A - 명시적 금지 패턴 없음)

## UNIQUE STYLES
- 모노톤 흑백 테마 (배경 #F5F5F5, 텍스트 #1A1A1A)
- Playfair Display 폰트
- 라운드 모서리 4-8px 버튼
- haptic feedback (flutter_vibrate)
- 입력 중복 숫자 비활성화 UI

## COMMANDS
```bash
flutter pub get          # 의존성 설치
flutter run              # 앱 실행
flutter build web        # 웹 빌드
flutter analyze          # 정적 분석
flutter test             # 테스트 실행
```

## NOTES
- flutter_riverpod 선언되어 있으나 실제 사용 확인 필요
- shared_preferences 선언되어 있으나 사용 패턴 확인 필요
- 테스트 파일 없음
- CI/CD 구성 없음
- 중복된 숫자 입력 불가 (UI에서 비활성화 처리)
- 4스트라이크 시 자동 결과 화면 이동
