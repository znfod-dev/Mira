import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:mira/core/utils/secure_storage_service.dart';

/// 앱에서 지원하는 언어.
enum AppLanguage {
  ko('한국어'),
  en('English'),
  ja('日本語'),
  vi('Tiếng Việt'),
  zh('中文');

  const AppLanguage(this.label);

  /// 드롭다운 등에 표시할 각 언어의 고유 이름.
  final String label;
}

/// 현재 선택된 언어를 보관하고, 기기에 영구 저장한다.
final localeProvider =
    NotifierProvider<LocaleController, AppLanguage>(LocaleController.new);

class LocaleController extends Notifier<AppLanguage> {
  @override
  AppLanguage build() {
    _load();
    return AppLanguage.ko;
  }

  Future<void> _load() async {
    final code = await ref.read(secureStorageServiceProvider).getLanguage();
    if (code != null) {
      state = AppLanguage.values.firstWhere(
        (e) => e.name == code,
        orElse: () => AppLanguage.ko,
      );
    }
  }

  Future<void> setLanguage(AppLanguage lang) async {
    state = lang;
    await ref.read(secureStorageServiceProvider).saveLanguage(lang.name);
  }
}

/// 번역 문자열 모음. `final s = S(ref.watch(localeProvider));` 형태로 사용.
class S {
  final AppLanguage l;
  const S(this.l);

  String _t(String ko, String en, String ja, String vi, String zh) {
    switch (l) {
      case AppLanguage.ko:
        return ko;
      case AppLanguage.en:
        return en;
      case AppLanguage.ja:
        return ja;
      case AppLanguage.vi:
        return vi;
      case AppLanguage.zh:
        return zh;
    }
  }

  // ── 공통 ──
  String get appTitle => 'Mira';
  String get cancel => _t('취소', 'Cancel', 'キャンセル', 'Hủy', '取消');
  String get delete => _t('삭제', 'Delete', '削除', 'Xóa', '删除');
  String get error =>
      _t('에러 발생', 'Error', 'エラーが発生しました', 'Đã xảy ra lỗi', '发生错误');

  // ── 하단 탭 ──
  String get navHome => _t('홈', 'Home', 'ホーム', 'Trang chủ', '首页');
  String get navSettings => _t('설정', 'Settings', '設定', 'Cài đặt', '设置');

  // ── 로그인 ──
  String get loginTitle => _t('로그인', 'Login', 'ログイン', 'Đăng nhập', '登录');
  String get username =>
      _t('사용자명', 'Username', 'ユーザー名', 'Tên người dùng', '用户名');
  String get password => _t('비밀번호', 'Password', 'パスワード', 'Mật khẩu', '密码');
  String get enterUsername => _t('사용자명을 입력하세요', 'Enter your username',
      'ユーザー名を入力してください', 'Vui lòng nhập tên người dùng', '请输入用户名');
  String get enterPassword => _t('비밀번호를 입력하세요', 'Enter your password',
      'パスワードを入力してください', 'Vui lòng nhập mật khẩu', '请输入密码');
  String get goSignup => _t('회원가입하기', 'Sign up', '新規登録', 'Đăng ký', '注册');
  String get loginFailed => _t(
      '로그인에 실패했습니다. 다시 시도해주세요.',
      'Login failed. Please try again.',
      'ログインに失敗しました。もう一度お試しください。',
      'Đăng nhập thất bại. Vui lòng thử lại.',
      '登录失败，请重试。');

  // ── 회원가입 ──
  String get signupTitle => _t('회원가입', 'Sign Up', '新規登録', 'Đăng ký', '注册');
  String get email => _t('이메일', 'Email', 'メール', 'Email', '邮箱');
  String get invalidEmail => _t('올바른 이메일을 입력하세요', 'Enter a valid email',
      '正しいメールを入力してください', 'Vui lòng nhập email hợp lệ', '请输入有效的邮箱');
  String get usernameLabel => _t('사용자명 (8~30자)', 'Username (8–30 chars)',
      'ユーザー名 (8〜30文字)', 'Tên người dùng (8–30 ký tự)', '用户名 (8–30个字符)');
  String get usernameRule => _t('사용자명은 8~30자여야 합니다',
      'Username must be 8–30 characters', 'ユーザー名は8〜30文字である必要があります',
      'Tên người dùng phải từ 8–30 ký tự', '用户名必须为8–30个字符');
  String get passwordLabel => _t('비밀번호 (영문+숫자 8자 이상)',
      'Password (letters + numbers, 8+)', 'パスワード (英数字8文字以上)',
      'Mật khẩu (chữ + số, 8 ký tự trở lên)', '密码 (字母+数字，8位以上)');
  String get passwordMin => _t('8자 이상 입력하세요', 'Enter at least 8 characters',
      '8文字以上入力してください', 'Nhập ít nhất 8 ký tự', '请输入至少8个字符');
  String get passwordRule => _t('영문과 숫자를 포함해야 합니다',
      'Must include letters and numbers', '英字と数字を含める必要があります',
      'Phải gồm cả chữ và số', '必须包含字母和数字');
  String get passwordConfirm => _t(
      '비밀번호 확인', 'Confirm Password', 'パスワード確認', 'Xác nhận mật khẩu', '确认密码');
  String get reenterPassword => _t('비밀번호를 다시 입력하세요', 'Re-enter your password',
      'パスワードをもう一度入力してください', 'Nhập lại mật khẩu', '请再次输入密码');
  String get passwordMismatch => _t('비밀번호가 일치하지 않습니다',
      'Passwords do not match', 'パスワードが一致しません', 'Mật khẩu không khớp', '密码不一致');
  String get countrySelect =>
      _t('국가 선택', 'Select Country', '国を選択', 'Chọn quốc gia', '选择国家');

  // ── 홈 ──
  String get emptyDiary => _t(
      'AI와 대화를 나누고 첫 일기를 만들어보세요',
      'Chat with AI and create your first diary',
      'AIと話して最初の日記を作ってみましょう',
      'Trò chuyện với AI và tạo nhật ký đầu tiên',
      '与AI聊天，创建你的第一篇日记');

  // ── 설정 / 프로필 ──
  String get settingsTitle => navSettings;
  String get profileLoadFailed => _t('프로필 로드 실패', 'Failed to load profile',
      'プロフィールの読み込みに失敗しました', 'Không tải được hồ sơ', '加载个人资料失败');
  String get profileLoadEmpty => _t('프로필을 불러올 수 없습니다.',
      'Could not load profile.', 'プロフィールを読み込めません。', 'Không thể tải hồ sơ.',
      '无法加载个人资料。');
  String get labelNickname =>
      _t('닉네임', 'Nickname', 'ニックネーム', 'Biệt danh', '昵称');
  String get labelCountry => _t('국가', 'Country', '国', 'Quốc gia', '国家');
  String get labelJob => _t('직업', 'Job', '職業', 'Nghề nghiệp', '职业');
  String get notSet => _t('미설정', 'Not set', '未設定', 'Chưa đặt', '未设置');
  String get editProfile =>
      _t('프로필 수정', 'Edit Profile', 'プロフィール編集', 'Chỉnh sửa hồ sơ', '编辑资料');
  String get logout => _t('로그아웃', 'Logout', 'ログアウト', 'Đăng xuất', '退出登录');
  String get logoutConfirm => _t('정말로 로그아웃 하시겠습니까?',
      'Are you sure you want to log out?', '本当にログアウトしますか？',
      'Bạn có chắc muốn đăng xuất?', '确定要退出登录吗？');
  String get deleteAccount =>
      _t('회원 탈퇴', 'Delete Account', '退会', 'Xóa tài khoản', '注销账户');
  String get languageSetting =>
      _t('언어 설정', 'Language', '言語設定', 'Ngôn ngữ', '语言');
  String get memorySetting =>
      _t('대화 기억', 'Conversation memory', '会話の記憶', 'Ghi nhớ hội thoại', '对话记忆');
  String get memorySettingDesc => _t(
      'Mira가 대화에서 배운 점을 기억해 더 잘 도와줍니다. 끄면 기억을 모으거나 사용하지 않아요.',
      'Mira remembers what it learns from your chats to help you better. Turn it off to stop collecting and using memories.',
      'Miraが会話から学んだことを記憶し、より良くサポートします。オフにすると記憶の収集・利用を停止します。',
      'Mira ghi nhớ những gì học được từ cuộc trò chuyện để hỗ trợ bạn tốt hơn. Tắt để ngừng thu thập và sử dụng ký ức.',
      'Mira 会记住从对话中学到的内容以更好地帮助你。关闭后将停止收集和使用记忆。');

  // ── 채팅 ──
  String get chatTitle =>
      _t('AI와의 대화', 'Chat with AI', 'AIとの会話', 'Trò chuyện với AI', '与AI对话');
  String get createDiary =>
      _t('일기 만들기', 'Create Diary', '日記を作成', 'Tạo nhật ký', '创建日记');
  String get qualityHint => _t(
      '조금 더 대화를 나누면 더 좋은 일기를 만들 수 있어요.',
      'Chat a bit more to create a better diary.',
      'もう少し会話すると、より良い日記が作れます。',
      'Trò chuyện thêm để tạo nhật ký tốt hơn.',
      '多聊一会儿可以生成更好的日记。');
  String get messageHint => _t('메시지를 입력하세요...', 'Type a message...',
      'メッセージを入力してください...', 'Nhập tin nhắn...', '请输入消息...');
  String get sendFailed => _t('메시지 전송 실패', 'Failed to send message',
      'メッセージの送信に失敗しました', 'Gửi tin nhắn thất bại', '发送消息失败');

  // ── 일기 생성 시트 ──
  String get createDiaryQ => _t(
      '이 대화를 바탕으로 일기를 만들까요?',
      'Create a diary from this chat?',
      'この会話から日記を作りますか？',
      'Tạo nhật ký từ cuộc trò chuyện này?',
      '根据这段对话创建日记吗？');
  String get diaryTitle =>
      _t('일기 제목', 'Diary Title', '日記のタイトル', 'Tiêu đề nhật ký', '日记标题');
  String get diaryTitleHint => _t('예: 즐거운 카페 나들이', 'e.g., A lovely café outing',
      '例: 楽しいカフェ巡り', 'VD: Buổi đi cà phê vui vẻ', '例: 愉快的咖啡馆之行');
  String get diaryLength =>
      _t('일기 길이 선택', 'Diary Length', '日記の長さ', 'Độ dài nhật ký', '日记长度');
  String get lengthShort => _t('짧게', 'Short', '短め', 'Ngắn', '短');
  String get lengthNormal => _t('보통', 'Normal', '普通', 'Vừa', '普通');
  String get lengthLong => _t('길게', 'Long', '長め', 'Dài', '长');
  String get enterTitle => _t('제목을 입력해주세요.', 'Please enter a title.',
      'タイトルを入力してください。', 'Vui lòng nhập tiêu đề.', '请输入标题。');
  String get create => _t('생성하기', 'Create', '作成する', 'Tạo', '生成');
  String get createFailed =>
      _t('생성 실패', 'Creation failed', '作成に失敗しました', 'Tạo thất bại', '生成失败');

  // ── 일기 상세 ──
  String get diaryDetailTitle =>
      _t('일기 상세', 'Diary', '日記の詳細', 'Chi tiết nhật ký', '日记详情');
  String get diaryLoadFailed => _t('일기를 불러올 수 없습니다',
      'Could not load diary', '日記を読み込めません', 'Không tải được nhật ký', '无法加载日记');
  String get diaryNotFound => _t('일기를 찾을 수 없습니다.', 'Diary not found.',
      '日記が見つかりません。', 'Không tìm thấy nhật ký.', '未找到日记。');
  String get aiMood =>
      _t('AI 분석 감정', 'AI mood', 'AI分析の感情', 'Cảm xúc AI phân tích', 'AI分析的情绪');
  String get summary => _t('요약', 'Summary', '要約', 'Tóm tắt', '摘要');
  String get viewConversation => _t('관련 대화 보기', 'View related chat',
      '関連する会話を見る', 'Xem cuộc trò chuyện liên quan', '查看相关对话');
  String get deleteDiaryTitle =>
      _t('일기 삭제', 'Delete Diary', '日記を削除', 'Xóa nhật ký', '删除日记');
  String get deleteDiaryMsg => _t('이 일기를 정말로 삭제하시겠습니까?',
      'Are you sure you want to delete this diary?', 'この日記を本当に削除しますか？',
      'Bạn có chắc muốn xóa nhật ký này?', '确定要删除这篇日记吗？');

  // ── 일기 직접 쓰기 ──
  String get writeDiaryTitle =>
      _t('일기 쓰기', 'Write Diary', '日記を書く', 'Viết nhật ký', '写日记');
  String get enterTitleContent => _t('제목과 내용을 모두 입력해주세요.',
      'Please enter both title and content.', 'タイトルと内容を入力してください。',
      'Vui lòng nhập cả tiêu đề và nội dung.', '请输入标题和内容。');
  String get saveFailed =>
      _t('저장 실패', 'Save failed', '保存に失敗しました', 'Lưu thất bại', '保存失败');
  String get selectDate =>
      _t('날짜 선택', 'Select Date', '日付を選択', 'Chọn ngày', '选择日期');
  String get titleHint => _t('제목', 'Title', 'タイトル', 'Tiêu đề', '标题');
  String get contentHint => _t('오늘 하루는 어땠나요?', 'How was your day?',
      '今日はどんな一日でしたか？', 'Hôm nay của bạn thế nào?', '今天过得怎么样？');

  // ── 날짜 형식 ──
  String fullDate(DateTime d) {
    switch (l) {
      case AppLanguage.ko:
        return DateFormat('yyyy년 MM월 dd일').format(d);
      case AppLanguage.ja:
      case AppLanguage.zh:
        return DateFormat('yyyy年MM月dd日').format(d);
      case AppLanguage.en:
      case AppLanguage.vi:
        return DateFormat('yyyy-MM-dd').format(d);
    }
  }

  String shortDate(DateTime d) => DateFormat('yyyy-MM-dd').format(d);
}
