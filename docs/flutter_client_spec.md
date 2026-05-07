# Overmind Flutter Client Specification

## 1. 프로젝트 개요 (Overview)

'Overmind'는 개인화된 AI 대화, 일기 생성, 국가별 맞춤형 AI 모델, 구독 시스템 및 다국어 번역을 제공하는 서비스입니다. Flutter 클라이언트는 이 백엔드 API와 통신하여 사용자에게 끊김없는 크로스 플랫폼 경험을 제공합니다.

---

## 2. 앱 아키텍처 및 공통 정책 (Architecture & Common Policies)

### 2.1 기술 스택

- **State Management**: Riverpod (전역 상태 및 뷰모델 관리)
- **Routing**: GoRouter (딥링크 및 선언적 라우팅 지원)
- **Network**: Dio (인터셉터 기반 토큰 관리 및 공통 에러 핸들링)
- **Local Storage**: `flutter_secure_storage` (JWT 보관), `shared_preferences` (테마, 언어 등)
- **Data Class**: `freezed` + `json_serializable` (불변 객체 및 JSON 직렬화)

### 2.2 서버 Base URL 구조 (Sub-Application 마운트)

서버는 기능별로 독립 Sub-Application을 마운트하는 구조입니다. **모든 API 호출 시 아래 prefix를 반드시 포함해야 합니다.**

| 기능 | Base URL | 설명 |
|---|---|---|
| 인증 / 프로필 | `/auth` | 로그인, 회원가입, 프로필 관리 |
| 일기 / 대화 | `/diary` | 일기 전용 AI 대화, 일기 생성/조회 |
| 번역 | `/translate` | 다국어 번역 |
| AI 채팅 | `/adjutant` | 일반 AI 채팅 서비스 |

예시: 로그인 → `POST {SERVER_HOST}/auth/api/login`

Dio `BaseOptions.baseUrl`은 `{SERVER_HOST}`까지만 설정하고, 각 서비스별 prefix를 요청 경로에 포함합니다.

### 2.3 인증 정책

- 인증이 필요한 모든 API: `Authorization: Bearer {JWT}` 헤더 포함
- JWT 유효 기간: 7일
- **번역 API (`/translate/api/translate`, `/translate/api/languages`)는 인증 불필요** (Public endpoint)

### 2.4 공통 에러 핸들링 (Dio Interceptor)

서버에서 내려주는 공통 포맷(`detail.error_code`, `detail.message`)을 파싱하여 중앙에서 처리합니다.

- **401 Unauthorized (`AUTH_1005`, `AUTH_1006`)**: 즉시 로그아웃 처리 및 로그인 화면으로 리다이렉트
- **403 Forbidden (`SUB_6003`)**: 프리미엄 기능 제한 → "구독 결제 바텀시트" 호출
- **504/502 Timeout (`AI_5001`, `AI_5002`)**: 재시도 다이얼로그 표시
- **기타 에러**: 하단 스낵바(Snackbar)로 `detail.message` 노출

---

## 3. 화면별 상세 구성 (Screen Composition & Flow)

앱은 크게 **인증 흐름(Auth Flow)**과 **메인 흐름(Main Flow)**으로 나뉩니다.

### 3.1 Auth Flow (인증 흐름)

#### 1. Splash Screen (`/`)

- **UI 구성**: 앱 로고, 중앙 로딩 인디케이터
- **로직**:
  1. `flutter_secure_storage`에서 JWT 존재 여부 확인
  2. JWT가 있다면 `GET /auth/api/me` + `GET /auth/api/profile` 병렬 호출하여 유효성 검증
  3. 유효하면 두 응답을 합쳐 전역 상태 초기화 후 `/home`으로 이동
  4. JWT 없거나 401 응답 시 토큰 삭제 후 `/login`으로 이동

#### 2. Login Screen (`/login`)

- **UI 구성**:
  - **Username** 입력 텍스트 필드 (이메일이 아님 — 회원가입 시 설정한 username)
  - 비밀번호 입력 텍스트 필드 (obscure 텍스트)
  - 로그인 버튼 (로딩 상태 지원)
  - "회원가입하기" 텍스트 버튼 (`/signup`으로 이동)
- **로직/API**:
  - `POST /auth/api/login`
  - Request body: `{ "username": "...", "password": "..." }`
  - 성공 시 `TokenResponse`에서 JWT 저장 후 `/home`으로 이동
  - 실패 시 에러 코드(`AUTH_1001` 등) 텍스트를 붉은색으로 폼 하단에 표시

#### 3. Signup Screen (`/signup`)

- **UI 구성**:
  - 이메일(`email`), 사용자명(`username`, 8~30자), 비밀번호 입력 폼
  - 비밀번호 복잡도 실시간 검증 가이드 (영문+숫자 8자 이상)
  - **국가 선택 드롭다운**: (KR, VN, US, JP, WW) — **[중요] AI 모델 라우팅의 핵심 정보**
  - 회원가입 버튼
- **로직/API**:
  - `POST /auth/api/signup`
  - Request body: `{ "email": "...", "username": "...", "password": "...", "country": "KR" }`
  - 성공 시 `TokenResponse`(JWT 포함) 반환 → JWT 즉시 저장 후 `/home`으로 이동
  - 실패 시 중복 이메일(`AUTH_1002`), 중복 username 등 에러 메시지 표시

---

### 3.2 Main Flow (Bottom Navigation Bar 기반)

로그인 성공 후 진입하는 메인 화면은 하단 네비게이션 바(Bottom Navigation Bar)를 통해 세 가지 탭으로 구성됩니다: **Home(일기/대화)**, **Translate(번역)**, **Profile(마이페이지)**.

#### Tab 1: Home / Dashboard Screen (`/home`)

- **UI 구성**:
  - **상단 App Bar**: 서비스 로고, 현재 사용자의 구독 상태(FREE 뱃지 또는 PREMIUM 황금 뱃지)
  - **최근 일기 영역**: 가로 스크롤(ListView.builder) 형태의 카드 리스트. 카드에는 날짜, 감정 이모지, 일기 제목, 요약이 표시됨.
  - **빈 상태(Empty State)**: 일기가 없을 경우 "AI와 대화를 나누고 첫 일기를 만들어보세요" 일러스트
  - **하단 FAB**: ➕ 아이콘 (새 대화 시작 버튼) / 📝 아이콘 (수동 일기 작성 버튼) 선택 가능 — SpeedDial 형태 권장
  - **광고 배너**: 구독이 FREE이고 `adFreePurchased`가 false인 경우에만 하단에 렌더링
- **로직/API**:
  - 진입 시 `GET /diary/api/diaries` 호출 (응답 모델 `DiaryListResponse` 참조). 무한 스크롤 구현 시 응답의 `total` 값을 기준으로 페이징 판단.
  - FAB(대화) 클릭 시 `/chat` 화면으로 이동
  - FAB(수동 작성) 클릭 시 `/diary/write` 화면으로 이동

#### Tab 2: Translation Screen (`/translate`)

- **UI 구성**:
  - **언어 선택기**: 출발어(Source) ↔ 도착어(Target) 드롭다운 및 스왑 버튼 (ko, vi, en, zh, ru)
  - **입력 텍스트 필드**: 멀티라인 텍스트 필드 (최대 10,000자)
  - **번역하기 버튼**
  - **결과 표시 영역**: 번역된 텍스트 및 복사 아이콘
- **로직/API**:
  - 화면 초기화 시 `GET /translate/api/languages` 호출하여 지원 언어 목록 로드
  - 번역 버튼 클릭 시 `POST /translate/api/translate` 호출
  - Request body: `{ "text": "...", "source_lang": "ko", "target_lang": "en", "provider": "claude" }`
  - **인증 토큰 불필요** (Public endpoint)

#### Tab 3: My Page / Profile Screen (`/profile`)

- **UI 구성**:
  - **프로필 헤더**: 프로필 이미지(원형, 탭 시 이미지 업로드), 닉네임, 이메일, username
  - **구독 섹션**: 현재 티어 표시(FREE/PREMIUM). 업그레이드 버튼 → `/paywall` 바텀시트
  - **상세 정보 리스트**:
    - 생년월일, 성별, 직업, 취미, 가족 구성, 반려동물, 선택 국가
    - 각 항목 옆에 '수정' 아이콘 제공
  - **계정 관리 섹션**: 비밀번호 변경 버튼, 로그아웃 버튼, 회원 탈퇴 버튼
- **로직/API**:
  - 진입 시 `GET /auth/api/me` + `GET /auth/api/profile` 병렬 호출하여 상태 채움
  - 프로필 이미지 탭 → `POST /auth/api/profile/image` (multipart/form-data, 최대 5MB, JPG/PNG)
  - '수정' 클릭 → 폼 다이얼로그 → `PUT /auth/api/profile` 호출
  - 로그아웃 → `POST /auth/api/logout` 호출 후 JWT 삭제 → `/login`으로 이동
  - 비밀번호 변경 → `/change-password` 화면으로 이동
  - 회원 탈퇴 → 확인 다이얼로그 → `DELETE /auth/api/account` 호출

---

### 3.3 대화 및 일기 생성 흐름 (Core Action Flow)

#### 1. Chat Room Screen (`/chat`)

- **UI 구성**:
  - **App Bar**: "AI와의 대화" 타이틀, '일기 만들기' 버튼 (우측 상단, `quality_info.is_sufficient`가 true일 때 활성화)
  - **메시지 리스트 영역**:
    - 내 메시지(우측 말풍선), AI 메시지(좌측 말풍선). 첨부된 이미지가 있으면(`image_url` 존재 시) 함께 렌더링.
    - ListView로 구성하며, 새 메시지 수신 시 하단으로 자동 스크롤
    - AI 응답 대기 중 타이핑 인디케이터 표시
  - **대화 품질 힌트**: 화면 상단 또는 입력창 위에 `quality_info.feedback_message` 노출 (예: "조금 더 대화를 나누면 더 좋은 일기를 만들 수 있어요.")
  - **입력 영역**: 텍스트 필드, **사진 첨부 버튼**, 전송 아이콘
- **로직/API**:
  1. 진입 시 `GET /diary/api/conversations/active?entry_date={오늘날짜}` 호출
     - 204/404이면 → `POST /diary/api/conversations` 호출하여 새 대화 시작
     - 기존 대화가 있으면 `ConversationResponse`의 `messages` 배열을 바탕으로 메시지 목록 복원
  2. **이미지 첨부 시**:
     - `POST /diary/api/images/upload` (multipart/form-data) 먼저 호출.
     - 응답으로 받은 `image_url`을 임시 저장.
  3. 메시지 전송: `POST /diary/api/conversations/{id}/messages`
     - Request body: `{ "content": "...", "image_url": "업로드한 이미지 URL (선택적)" }`
     - Response: `AIMessageResponse` (아래 스키마 참고)
     - `quality_info.is_sufficient`를 확인하여 '일기 만들기' 버튼 활성/비활성 제어
  4. **백엔드 폴백 시스템 인지**: 응답 지연(`AI_5001`) 시 "AI 연결이 지연되고 있습니다. 재시도 중입니다." 토스트 표시. 클라이언트 타임아웃을 넉넉히 설정 (권장 60초 이상).

**AIMessageResponse 스키마**:
```json
{
  "message_id": 5,
  "content": "회사에서 새 프로젝트라니 흥미로워요! 어떤 프로젝트인지 더 들려주세요.",
  "created_at": "2025-12-09T14:30:00",
  "quality_info": {
    "is_sufficient": false,
    "quality_level": "minimal",
    "user_message_count": 2,
    "total_user_content_length": 45,
    "avg_user_message_length": 22.5,
    "feedback_message": "조금 더 대화를 나누면 더 좋은 일기를 만들 수 있어요."
  }
}
```

#### 2. 대화 종료 및 일기 생성 모달 (BottomSheet)

- **진입점**: Chat Room의 '일기 만들기' 버튼 클릭 시 (`quality_info.is_sufficient == true`인 경우만 활성)
- **UI 구성**:
  - "이 대화를 바탕으로 일기를 만들까요?" 텍스트
  - **일기 제목 입력 필드** (필수)
  - **일기 길이 선택 칩(Choice Chips)**: [짧게(summary)], [보통(normal)], [길게(detailed)]
  - 생성하기 버튼
- **로직/API**:
  1. `POST /diary/api/conversations/{id}/complete` 호출하여 대화 완료 처리
  2. `POST /diary/api/diaries?conversation_id={id}` 호출
     - Request body: `{ "length_type": "normal", "title": "새로운 프로젝트 시작" }`
     - `conversation_id`는 **query parameter**로 전달 (body 아님)
  3. 전체 화면 로딩 오버레이 표시
  4. 완료 시 `/diary/detail/{id}`로 이동 (에러 발생 시 `DIARY_4003` 스낵바)

#### 3. Diary Detail Screen (`/diary/detail/{id}`)

- **UI 구성**:
  - **App Bar**: 일기 제목, 삭제 아이콘 버튼
  - **감정 및 요약 카드**: AI 분석 감정(`mood`) 기반 배경색/이모지 처리, 한 줄 요약(`summary`)
  - **본문 영역**: 일기 텍스트 전체 표시 (스크롤)
  - **AI 검수 버튼**: "AI에게 검수 받기" 버튼 → `/diary/review/{id}` 화면으로 이동
  - **관련 대화 보기 버튼**: `conversation_id`가 있을 때만 표시, 원본 대화 팝업/이동
- **로직/API**:
  - `/home` 리스트에서 진입 시 로컬 캐시 데이터 사용, 없으면 `GET /diary/api/diaries/{id}` 호출
  - 삭제 → 확인 다이얼로그 → `DELETE /diary/api/diaries/{id}` → `/home`으로 이동

#### 4. Manual Diary Write Screen (`/diary/write`)

- **UI 구성**:
  - **App Bar**: "일기 쓰기" 타이틀, 저장 버튼
  - **날짜 선택기**: DatePicker (기본값: 오늘)
  - **제목 입력 필드** (필수)
  - **본문 텍스트 입력 필드**: 멀티라인 (최대 50,000자)
  - **AI 검수 버튼**: 저장 전 "AI 검수 받기" 버튼 (선택)
- **로직/API**:
  - AI 검수 클릭 시 `POST /diary/api/diaries/review` 호출 (아래 검수 화면 참고)
  - 저장 버튼 클릭 시 `POST /diary/api/diaries/manual`
    - Request body: `{ "entry_date": "2025-12-24", "title": "...", "content": "..." }`
  - 완료 시 `/diary/detail/{id}`로 이동

#### 5. Diary AI Review Screen (`/diary/review`)

- **UI 구성**:
  - **App Bar**: "AI 검수" 타이틀
  - **전반적 피드백 카드**: `overall_feedback` 텍스트 표시
  - **감정 분석**: `mood` 뱃지 표시
  - **개선 제안 리스트**: 각 `suggestion` 항목을 원본↔제안 비교 카드로 표시 (type, reason 포함)
  - **개선된 전체 일기**: `improved_content`가 있을 경우 펼침 표시
  - **이 버전으로 저장 버튼**
- **로직/API**:
  - `POST /diary/api/diaries/review`
  - Request body: `{ "title": "...", "content": "..." }`
  - Response: `DiaryReviewResponse` (아래 스키마 참고)

---

### 3.4 보조 화면 (Secondary Screens)

#### 1. Change Password Screen (`/change-password`)

- **UI 구성**: 현재 비밀번호, 새 비밀번호, 새 비밀번호 확인 입력 필드, 변경 버튼
- **로직/API**:
  - `POST /auth/api/change-password`
  - Request body: `{ "current_password": "...", "new_password": "..." }`
  - 성공 시 스낵바 표시 후 이전 화면으로 이동

#### 2. Account Delete Confirm Dialog

- **UI 구성**: "정말로 탈퇴하시겠습니까? 모든 데이터가 삭제됩니다." 경고 텍스트, 취소 / 탈퇴 버튼
- **로직/API**:
  - `DELETE /auth/api/account`
  - 성공 시 JWT 삭제 후 `/login`으로 이동

---

### 3.5 구독 및 결제 (Premium Flow)

#### Paywall BottomSheet (`/paywall`)

- **진입점**: 프리미엄 기능 접근 시 `SUB_6003` 발생, 또는 마이페이지 업그레이드 버튼 클릭
- **UI 구성**:
  - "프리미엄으로 업그레이드하고 최고의 AI를 경험하세요!" (gpt-4o, claude-opus 지원 강조)
  - FREE 혜택 vs PREMIUM 혜택 비교 테이블 (광고 제거, 고급 모델 사용 등)
  - 월간/연간 구독 버튼, 일회성 광고 제거 버튼 분리
- **로직**:
  - In-App Purchase(IAP) 모듈 연동 필요 (iOS: StoreKit, Android: Billing Library)
  - 결제 완료 후 구독 상태 전역 갱신 필요 (서버 구독 API 추가 예정 — 현재 미구현)

---

## 4. API 엔드포인트 전체 목록

### 4.1 인증 / 프로필 (`/auth`)

| Method | Path | 인증 | 설명 |
|---|---|---|---|
| `POST` | `/auth/api/signup` | ❌ | 회원가입 → `TokenResponse` 반환 |
| `POST` | `/auth/api/login` | ❌ | 로그인 → `TokenResponse` 반환 |
| `POST` | `/auth/api/logout` | ✅ | 로그아웃 (클라이언트 JWT 삭제) |
| `DELETE` | `/auth/api/account` | ✅ | 계정 및 모든 데이터 삭제 |
| `GET` | `/auth/api/me` | ✅ | 현재 유저 계정 정보 |
| `POST` | `/auth/api/change-password` | ✅ | 비밀번호 변경 |
| `GET` | `/auth/api/profile` | ✅ | 프로필 정보 조회 |
| `PUT` | `/auth/api/profile` | ✅ | 프로필 정보 수정 |
| `POST` | `/auth/api/profile/image` | ✅ | 프로필 이미지 업로드 (multipart) |

### 4.2 일기 / 대화 (`/diary`)

| Method | Path | 인증 | 설명 |
|---|---|---|---|
| `POST` | `/diary/api/conversations` | ✅ | 새 일기 대화 시작 |
| `GET` | `/diary/api/conversations/active` | ✅ | 날짜별 활성 대화 조회 (`?entry_date=YYYY-MM-DD`) |
| `POST` | `/diary/api/conversations/{id}/messages` | ✅ | 메시지 전송 → `AIMessageResponse` |
| `POST` | `/diary/api/images/upload` | ✅ | 대화에 사용될 이미지 업로드 (multipart) |
| `POST` | `/diary/api/conversations/{id}/complete` | ✅ | 대화 완료 처리 |
| `POST` | `/diary/api/diaries` | ✅ | 대화 기반 일기 생성 (`?conversation_id={id}`) |
| `GET` | `/diary/api/diaries` | ✅ | 일기 목록 (`?start_date=&end_date=&limit=&offset=`) → `DiaryListResponse` 반환 |
| `GET` | `/diary/api/diaries/{id}` | ✅ | 일기 상세 조회 |
| `GET` | `/diary/api/diaries/date/{entry_date}` | ✅ | 날짜별 일기 조회 (없으면 null 반환) |
| `DELETE` | `/diary/api/diaries/{id}` | ✅ | 일기 삭제 |
| `POST` | `/diary/api/diaries/manual` | ✅ | 대화 없이 수동 일기 작성 |
| `POST` | `/diary/api/diaries/review` | ✅ | AI 일기 검수 |

### 4.3 번역 (`/translate`)

| Method | Path | 인증 | 설명 |
|---|---|---|---|
| `POST` | `/translate/api/translate` | ❌ | 텍스트 번역 |
| `GET` | `/translate/api/languages` | ❌ | 지원 언어 목록 조회 |

---

## 5. 프론트엔드 데이터 모델 (Dart Models)

Freezed와 Json Serializable을 활용한 데이터 모델 구조입니다.

```dart
// user.dart — GET /auth/api/me 응답
@freezed
class UserInfo with _$UserInfo {
  const factory UserInfo({
    required int id,
    required String email,
    required String username,
    required String role,      // "user" or "admin"
    required bool isActive,
    required bool isBlocked,
    required DateTime createdAt,
  }) = _UserInfo;

  factory UserInfo.fromJson(Map<String, dynamic> json) => _$UserInfoFromJson(json);
}

// profile.dart — GET /auth/api/profile 응답
@freezed
class UserProfile with _$UserProfile {
  const factory UserProfile({
    required int id,
    required int userId,
    String? nickname,
    DateTime? birthDate,
    String? gender,
    String? job,
    String? hobbies,
    String? familyComposition,
    String? pets,
    String? country,           // "KR", "VN", "US", "JP", "WW"
    String? profileImageUrl,
  }) = _UserProfile;

  factory UserProfile.fromJson(Map<String, dynamic> json) => _$UserProfileFromJson(json);
}

// subscription.dart — 구독 API 추가 시 사용 (현재 서버 미구현)
@freezed
class Subscription with _$Subscription {
  const factory Subscription({
    required String tier,          // "free" or "premium" (lowercase)
    required bool adFreePurchased,
    required bool isActive,
    DateTime? startsAt,
    DateTime? expiresAt,
  }) = _Subscription;

  factory Subscription.fromJson(Map<String, dynamic> json) => _$SubscriptionFromJson(json);
}

// conversation.dart
@freezed
class MessageResponse with _$MessageResponse {
  const factory MessageResponse({
    required int id,
    required String role,
    required String content,
    String? imageUrl,
    required DateTime createdAt,
  }) = _MessageResponse;

  factory MessageResponse.fromJson(Map<String, dynamic> json) => _$MessageResponseFromJson(json);
}

@freezed
class ConversationResponse with _$ConversationResponse {
  const factory ConversationResponse({
    required int id,
    required int userId,
    required DateTime entryDate,
    required DateTime startedAt,
    DateTime? endedAt,
    required String status,
    @Default([]) List<MessageResponse> messages,
  }) = _ConversationResponse;

  factory ConversationResponse.fromJson(Map<String, dynamic> json) => _$ConversationResponseFromJson(json);
}

@freezed
class ConversationQualityInfo with _$ConversationQualityInfo {
  const factory ConversationQualityInfo({
    required bool isSufficient,
    required String qualityLevel,  // "insufficient" | "minimal" | "good" | "excellent"
    required int userMessageCount,
    required int totalUserContentLength,
    required double avgUserMessageLength,
    required String feedbackMessage,
  }) = _ConversationQualityInfo;

  factory ConversationQualityInfo.fromJson(Map<String, dynamic> json) =>
      _$ConversationQualityInfoFromJson(json);
}

@freezed
class AiMessageResponse with _$AiMessageResponse {
  const factory AiMessageResponse({
    required int messageId,
    required String content,
    String? imageUrl,
    required DateTime createdAt,
    ConversationQualityInfo? qualityInfo,
  }) = _AiMessageResponse;

  factory AiMessageResponse.fromJson(Map<String, dynamic> json) =>
      _$AiMessageResponseFromJson(json);
}

// diary.dart — GET /diary/api/diaries/{id} 응답
@freezed
class DiaryEntry with _$DiaryEntry {
  const factory DiaryEntry({
    required int id,
    required int userId,
    required String title,
    required String content,
    required DateTime entryDate,
    required String lengthType,   // "summary" | "normal" | "detailed"
    int? conversationId,
    String? mood,                 // "긍정적" | "부정적" | "중립" | "복합적"
    String? summary,
    required DateTime createdAt,
  }) = _DiaryEntry;

  factory DiaryEntry.fromJson(Map<String, dynamic> json) => _$DiaryEntryFromJson(json);
}

@freezed
class DiaryListResponse with _$DiaryListResponse {
  const factory DiaryListResponse({
    required List<DiaryEntry> entries,
    required int total,
  }) = _DiaryListResponse;

  factory DiaryListResponse.fromJson(Map<String, dynamic> json) => _$DiaryListResponseFromJson(json);
}

// token_response.dart — POST /auth/api/login, /auth/api/signup 응답
@freezed
class TokenResponse with _$TokenResponse {
  const factory TokenResponse({
    required String accessToken,
    required String tokenType,
    required UserInfo user,
  }) = _TokenResponse;

  factory TokenResponse.fromJson(Map<String, dynamic> json) => _$TokenResponseFromJson(json);
}
```

---

## 6. 기능별 구현 체크리스트

| 기능 | 화면 | 주요 API | 구현 우선순위 |
|---|---|---|---|
| 로그인 / 회원가입 | `/login`, `/signup` | `POST /auth/api/login`, `POST /auth/api/signup` | P0 |
| Splash 인증 검증 | `/` | `GET /auth/api/me`, `GET /auth/api/profile` | P0 |
| 일기 목록 | `/home` | `GET /diary/api/diaries` | P0 |
| 일기 대화 (이미지 첨부 포함) | `/chat` | `POST /diary/api/conversations`, `POST .../images/upload`, `POST .../messages` | P0 |
| 일기 생성 | BottomSheet | `POST .../complete`, `POST /diary/api/diaries` | P0 |
| 일기 상세 | `/diary/detail/{id}` | `GET /diary/api/diaries/{id}` | P0 |
| 번역 | `/translate` | `POST /translate/api/translate` | P1 |
| 프로필 조회/수정 | `/profile` | `GET/PUT /auth/api/profile` | P1 |
| 수동 일기 작성 | `/diary/write` | `POST /diary/api/diaries/manual` | P1 |
| AI 일기 검수 | `/diary/review` | `POST /diary/api/diaries/review` | P1 |
| 비밀번호 변경 | `/change-password` | `POST /auth/api/change-password` | P2 |
| 프로필 이미지 업로드 | `/profile` | `POST /auth/api/profile/image` | P2 |
| 계정 삭제 | 다이얼로그 | `DELETE /auth/api/account` | P2 |
| 날짜별 일기 조회 (달력 뷰) | 추가 예정 | `GET /diary/api/diaries/date/{date}` | P3 |
| 구독 / 결제 | `/paywall` | 서버 API 미구현 — IAP 연동 필요 | P3 |