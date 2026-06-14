# Mira

Mira는 Overmind의 Flutter 클라이언트입니다. AI와 대화하며 일기를 만들고, 사진을 첨부해 사진일기를 생성/조회/편집할 수 있습니다.

## 현재 주요 기능

- 로그인/회원가입/프로필
- 일기 목록
- AI 대화형 일기 작성
- 사진일기 대화 화면
  - 사진 다중 선택
  - 업로드 전 압축
  - EXIF 제거
  - 사진 썸네일 큐
  - 상태 표시: ready, pending, active, discussed, skipped
  - 썸네일 탭 포커스 전환
  - 일기 생성 전 pending 사진 포함/제외 확인
- 일기 상세
  - 사진일기/대화일기 source 배지
  - 태그 칩
  - 사진 갤러리
  - 사진 확대 미리보기
  - AI caption 표시
- 일기 편집
  - 제목 수정
  - 본문 수정
  - 태그 수정
- 일기 삭제 API 연동
- 다국어 기반 구조
  - 기존 i18n 구조는 있으나, 사진일기 신규 문구의 4개 언어 정리는 9단계 범위

## 기술 스택

- Flutter / Dart
- flutter_riverpod
- riverpod_generator
- go_router
- dio
- flutter_secure_storage
- shared_preferences
- freezed
- json_serializable
- image_picker
- flutter_image_compress

## 실행

### 1. 의존성 설치

```powershell
cd .\Mira
flutter pub get
```

### 2. 코드 생성

모델이나 Riverpod provider를 수정한 뒤에는 생성 파일을 갱신합니다.

```powershell
dart run build_runner build --delete-conflicting-outputs
```

현재 사용 중인 build_runner 버전에서는 `--delete-conflicting-outputs` 옵션이 경고로 무시될 수 있지만, 생성은 정상 수행됩니다.

### 3. 앱 실행

```powershell
flutter run
```

백엔드 기본 주소:

| 환경 | 주소 |
| --- | --- |
| Android Emulator | `http://10.0.2.2:8000` |
| Windows/macOS/web | `http://localhost:8000` |

백엔드는 `Daggoth`에서 먼저 실행되어 있어야 합니다.

## 검증

```powershell
flutter analyze
flutter test
```

최근 확인 결과:

```text
No issues found
All tests passed
```

## 주요 파일

| 파일 | 역할 |
| --- | --- |
| `lib/core/network/dio_client.dart` | API base URL, Dio, 인증 interceptor |
| `lib/core/router/router.dart` | 라우팅 |
| `lib/core/i18n/app_localization.dart` | 앱 다국어 문자열 |
| `lib/features/diary/data/diary_repository.dart` | 일기/사진일기 API client |
| `lib/features/diary/domain/diary_models.dart` | Freezed 모델 |
| `lib/features/diary/presentation/chat_screen.dart` | AI 대화와 사진 큐 화면 |
| `lib/features/diary/presentation/chat_notifier.dart` | 대화 상태/업로드/생성 로직 |
| `lib/features/diary/presentation/diary_detail_screen.dart` | 일기 상세/사진 갤러리/편집/삭제 |
| `lib/features/diary/presentation/create_diary_sheet.dart` | 일기 생성 하단 시트 |

## 사진일기 앱 흐름

1. 채팅 화면에서 사진 버튼을 누른다.
2. 사진을 선택하면 앱이 압축하고 EXIF를 제거한 뒤 업로드한다.
3. 업로드된 사진은 ready 상태로 썸네일 큐에 표시된다.
4. 메시지를 보내면 `new_image_id`가 서버로 전달되고 서버 큐에 들어간다.
5. 썸네일을 탭하면 다음 메시지의 `focus_image_id`로 사용된다.
6. 일기 생성 전 pending 사진이 있으면 포함/제외를 선택한다.
7. 생성 후 상세 화면에서 사진, 태그, source 배지를 확인한다.
8. 상세 화면에서 제목/본문/태그를 수정할 수 있다.

## 계획서 정합 상태

`plan/사진일기_개발계획서.md` 기준 Flutter 7~8단계가 완료되었습니다.

- 7단계: 프론트 대화 화면 사진 큐 완료
- 8단계: 상세 + 태그 UI + 편집 UI 완료
- 9단계: 다국어 + QA 남음
