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
  String get memorySettingPolicy => _t(
      '일기와 대화에서 반복되는 관심사, 선호, 중요한 맥락만 저장합니다. 비밀번호나 결제 정보처럼 민감한 정보는 기억 대상으로 삼지 않으며, 언제든 끌 수 있습니다.',
      'Mira stores only recurring interests, preferences, and important context from diaries and chats. Sensitive information such as passwords or payment details is not intended to be remembered, and you can turn this off anytime.',
      '日記と会話から、繰り返し現れる関心・好み・重要な文脈だけを保存します。パスワードや決済情報のような機密情報は記憶対象にせず、いつでもオフにできます。',
      'Mira chỉ lưu các mối quan tâm, sở thích và ngữ cảnh quan trọng lặp lại trong nhật ký và trò chuyện. Thông tin nhạy cảm như mật khẩu hoặc thanh toán không được dùng làm ký ức, và bạn có thể tắt bất cứ lúc nào.',
      'Mira 只保存日记和对话中反复出现的兴趣、偏好和重要上下文。密码、支付信息等敏感内容不会作为记忆目标，你也可以随时关闭。');
  String get memoryConsentTitle =>
      _t('대화 기억 켜기', 'Turn on conversation memory', '会話の記憶をオン', 'Bật ghi nhớ hội thoại', '开启对话记忆');
  String get memoryConsentMessage => _t(
      '켜면 Mira가 앞으로의 일기와 대화에서 오래 도움이 되는 맥락을 저장하고 다음 대화에 참고합니다. 설정에서 언제든 끌 수 있습니다.',
      'When enabled, Mira stores long-term helpful context from future diaries and chats and may use it in later conversations. You can turn it off anytime in settings.',
      'オンにすると、Miraは今後の日記と会話から長く役立つ文脈を保存し、次の会話で参照します。設定でいつでもオフにできます。',
      'Khi bật, Mira sẽ lưu ngữ cảnh hữu ích lâu dài từ nhật ký và cuộc trò chuyện sau này và có thể dùng trong các cuộc trò chuyện tiếp theo. Bạn có thể tắt bất cứ lúc nào trong cài đặt.',
      '开启后，Mira 会从之后的日记和对话中保存长期有帮助的上下文，并可能在后续对话中参考。你可以随时在设置中关闭。');
  String get enableMemory =>
      _t('켜기', 'Turn on', 'オンにする', 'Bật', '开启');
  String get personaSetting =>
      _t('AI 친구', 'AI friend', 'AIフレンド', 'Bạn AI', 'AI朋友');
  String get personaSettingDesc => _t(
      'Mira의 이름, 말투, 성격을 고릅니다. 선택값은 안전한 방식으로만 대화 스타일에 반영됩니다.',
      'Choose Mira’s name, tone, and personality. Choices only affect chat style through safe presets.',
      'Miraの名前・話し方・性格を選びます。選択内容は安全なプリセットとして会話スタイルにだけ反映されます。',
      'Chọn tên, giọng điệu và tính cách của Mira. Các lựa chọn chỉ ảnh hưởng đến phong cách trò chuyện qua mẫu an toàn.',
      '选择 Mira 的名字、语气和性格。所选内容只会通过安全预设影响聊天风格。');
  String get personaName =>
      _t('이름', 'Name', '名前', 'Tên', '名字');
  String get personaTone =>
      _t('말투', 'Tone', '話し方', 'Giọng điệu', '语气');
  String get personaPersonality =>
      _t('성격', 'Personality', '性格', 'Tính cách', '性格');
  String get personaDepth =>
      _t('대화 깊이', 'Conversation depth', '会話の深さ', 'Độ sâu trò chuyện', '对话深度');
  String get personaSave =>
      _t('AI 친구 저장', 'Save AI friend', 'AIフレンドを保存', 'Lưu bạn AI', '保存AI朋友');
  String get personaSaved =>
      _t('AI 친구 설정이 저장되었습니다.', 'AI friend settings saved.',
          'AIフレンド設定を保存しました。', 'Đã lưu cài đặt bạn AI.', 'AI朋友设置已保存。');
  String get tonePolite =>
      _t('다정한 존댓말', 'Warm polite', 'やさしい丁寧語', 'Lịch sự ấm áp', '温和礼貌');
  String get toneCasual =>
      _t('친근한 반말', 'Friendly casual', '親しいくだけた口調', 'Thân mật', '亲切随意');
  String get toneSoft =>
      _t('차분하고 부드럽게', 'Calm and soft', '落ち着いて柔らかく', 'Điềm tĩnh dịu dàng', '平静柔和');
  String get toneCheerful =>
      _t('밝고 편안하게', 'Bright and easygoing', '明るく気楽に', 'Tươi sáng thoải mái', '明快轻松');
  String get personalityWarm =>
      _t('다정한 친구', 'Warm friend', 'やさしい友だち', 'Người bạn ấm áp', '温暖朋友');
  String get personalityCalm =>
      _t('차분한 친구', 'Calm listener', '落ち着いた聞き手', 'Người lắng nghe điềm tĩnh', '平静倾听者');
  String get personalityHonest =>
      _t('솔직한 친구', 'Kindly honest', 'やさしく率直', 'Thành thật tử tế', '温柔坦诚');
  String get personalityPlayful =>
      _t('유쾌한 친구', 'Playful friend', '楽しい友だち', 'Người bạn vui vẻ', '有趣朋友');
  String get personalityPractical =>
      _t('현실적인 친구', 'Practical friend', '現実的な友だち', 'Người bạn thực tế', '务实朋友');
  String get depthLight =>
      _t('가볍게', 'Light', '軽め', 'Nhẹ nhàng', '轻松');
  String get depthBalanced =>
      _t('균형 있게', 'Balanced', 'バランスよく', 'Cân bằng', '平衡');
  String get depthDeep =>
      _t('조금 깊게', 'A little deeper', '少し深く', 'Sâu hơn một chút', '稍微深入');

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

  // ── 일기 편집 / 사진일기 ──
  String get photoDiary =>
      _t('사진일기', 'Photo Diary', '写真日記', 'Nhật ký ảnh', '照片日记');
  String get chatDiary =>
      _t('대화일기', 'Chat Diary', '会話日記', 'Nhật ký trò chuyện', '对话日记');
  String get enterContent => _t('본문을 입력해주세요.', 'Please enter content.',
      '本文を入力してください。', 'Vui lòng nhập nội dung.', '请输入正文。');
  String get tagsMax => _t('태그는 최대 10개까지 입력할 수 있습니다.',
      'You can add up to 10 tags.', 'タグは最大10個まで入力できます。',
      'Bạn có thể thêm tối đa 10 thẻ.', '最多可添加10个标签。');
  String get tagTooLong => _t('태그는 30자 이하로 입력해주세요.',
      'Each tag must be 30 characters or fewer.', 'タグは30文字以下で入力してください。',
      'Mỗi thẻ phải từ 30 ký tự trở xuống.', '每个标签不超过30个字符。');
  String get editDiary =>
      _t('일기 편집', 'Edit Diary', '日記を編集', 'Chỉnh sửa nhật ký', '编辑日记');
  String get contentLabel =>
      _t('본문', 'Content', '本文', 'Nội dung', '正文');
  String get tagsLabel => _t('태그', 'Tags', 'タグ', 'Thẻ', '标签');
  String get tagsHint => _t('카페, 친구, 노을', 'café, friend, sunset',
      'カフェ, 友達, 夕焼け', 'cà phê, bạn bè, hoàng hôn', '咖啡馆, 朋友, 晚霞');
  String get save => _t('저장', 'Save', '保存', 'Lưu', '保存');

  // ── 사진 대화 큐 ──
  String get photoUploadFailed => _t('사진 업로드 실패', 'Photo upload failed',
      '写真のアップロードに失敗しました', 'Tải ảnh lên thất bại', '照片上传失败');
  String get sendPhotoFirst => _t('첨부한 사진을 먼저 메시지로 전송해주세요.',
      'Please send the attached photo as a message first.',
      '添付した写真を先にメッセージで送信してください。',
      'Vui lòng gửi ảnh đính kèm dưới dạng tin nhắn trước.',
      '请先将附加的照片作为消息发送。');
  String get pendingPhotosTitle => _t('안 다룬 사진이 있습니다',
      'You have unaddressed photos', 'まだ扱っていない写真があります',
      'Có ảnh chưa được đề cập', '有未处理的照片');
  String pendingPhotosMsg(int count) => _t(
      '안 다룬 사진 $count장을 일기에 넣을까요?',
      'Add $count unaddressed photo(s) to the diary?',
      '扱っていない写真$count枚を日記に入れますか？',
      'Thêm $count ảnh chưa được đề cập vào nhật ký?',
      '要将$count张未处理的照片加入日记吗？');
  String get excludePhotos => _t('빼기', 'Exclude', '除く', 'Loại bỏ', '排除');
  String get includePhotos => _t('넣기', 'Include', '入れる', 'Thêm vào', '加入');

  // ── 번역 ──
  String get translateTitle => _t('번역', 'Translate', '翻訳', 'Dịch', '翻译');
  String get translateFailed => _t('번역 실패', 'Translation failed',
      '翻訳に失敗しました', 'Dịch thất bại', '翻译失败');
  String get translateSourceLang => _t('출발어', 'Source language',
      '原文の言語', 'Ngôn ngữ nguồn', '源语言');
  String get translateTargetLang => _t('도착어', 'Target language',
      '訳文の言語', 'Ngôn ngữ đích', '目标语言');
  String get translateResult => _t('번역 결과', 'Translation',
      '翻訳結果', 'Kết quả dịch', '翻译结果');
  String get translateInputHint => _t('번역할 내용을 입력하세요...',
      'Enter text to translate...', '翻訳する内容を入力してください...',
      'Nhập nội dung cần dịch...', '请输入要翻译的内容...');
  String get translateAction =>
      _t('번역하기', 'Translate', '翻訳する', 'Dịch', '翻译');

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
