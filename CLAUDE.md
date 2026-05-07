# Overmind Flutter Project

## 프로젝트 개요

Overmind는 개인화된 AI 대화, 일기 생성, 다국어 번역을 제공하는 Flutter 앱입니다.
전체 클라이언트 스펙은 `docs/flutter_client_spec.md`를 참고하세요.

## 기술 스택

- **상태 관리**: Riverpod (riverpod_annotation 기반 코드 생성)
- **라우팅**: GoRouter
- **네트워크**: Dio (인터셉터 기반 토큰 관리)
- **로컬 저장소**: flutter_secure_storage (JWT), shared_preferences (설정)
- **데이터 클래스**: Freezed + json_serializable

## 코딩 규칙 — 반드시 준수

### 1. const 생성자

모든 StatelessWidget, 불변 위젯에 `const` 생성자를 사용한다.
`const`로 선언 가능한 모든 위젯 인스턴스에 `const`를 붙인다.

### 2. 위젯 분리

build 메서드가 50줄을 넘으면 반드시 별도 위젯으로 분리한다.

### 3. Riverpod Provider keepAlive 기준

- `@Riverpod(keepAlive: true)`: Auth, Router, Dio 등 앱 전체 수명 동안 유지
- `@riverpod` (AutoDispose): ViewModel, UseCase 등 화면 수명과 함께 dispose

### 4. async gap 이후 BuildContext 금지

`await` 이후 `context`를 사용하려면 반드시 `mounted` 체크. GoRouter를 통한 네비게이션 권장.

```dart
// Bad
await something();
Navigator.of(context).pop();

// Good
await something();
if (!mounted) return;
Navigator.of(context).pop();
```

### 5. ConsumerWidget 우선

로컬 상태가 없으면 `ConsumerWidget`, 로컬 상태가 필요하면 `ConsumerStatefulWidget`.
`StatefulWidget` 단독 사용은 Riverpod이 필요 없는 경우에만.

### 6. print 금지

`print()` 대신 `debugPrint()` 사용.

### 7. 리스트는 ListView.builder

아이템 수가 정해지지 않았거나 많은 리스트는 항상 `ListView.builder` 사용.

### 8. Controllers/Subscriptions dispose 필수

`TextEditingController`, `ScrollController`, `AnimationController`, `StreamSubscription`, `Timer`, `FocusNode` 등 생성한 객체는 반드시 `dispose()` 또는 `cancel()` 호출.

### 9. 에러 로깅

에러는 `FirebaseCrashlytics`로 로깅.

### 10. 타입 안전성

`dynamic` 타입 최소화. Force unwrap(`!`) 대신 null 체크 권장.

## 상세 규칙 파일

- `.claude/rules/widget-optimization.md` — 위젯 최적화
- `.claude/rules/state-management.md` — Riverpod 상태 관리 패턴
- `.claude/rules/rendering-performance.md` — 렌더링 성능 최적화
- `.claude/rules/async-patterns.md` — 비동기 처리 패턴
- `.claude/rules/memory-management.md` — 메모리 관리 및 dispose 패턴

## API 서버 구조

Base URL은 `{SERVER_HOST}`까지만 설정. 각 요청 경로에 서비스 prefix 포함.

| 서비스 | Prefix |
|--------|--------|
| 인증/프로필 | `/auth` |
| 일기/대화 | `/diary` |
| 번역 | `/translate` |
| AI 채팅 | `/adjutant` |

- 인증 API: `Authorization: Bearer {JWT}` 헤더 필수
- 번역 API(`/translate/api/translate`, `/translate/api/languages`): 인증 불필요 (Public)

## 에러 핸들링 (Dio Interceptor)

| 에러 코드 | 처리 방식 |
|-----------|-----------|
| 401 `AUTH_1005`, `AUTH_1006` | 즉시 로그아웃 → `/login` |
| 403 `SUB_6003` | 구독 결제 바텀시트 |
| 504/502 `AI_5001`, `AI_5002` | 재시도 다이얼로그 |
| 기타 | 하단 Snackbar로 `detail.message` 노출 |
