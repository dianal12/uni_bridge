// main.dart — UniBridge App (Полностью на корейском, Максимально Наполненный)
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  await Hive.openBox('settings');
  await Hive.openBox('data');

  SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
    statusBarColor: Colors.transparent,
    statusBarIconBrightness: Brightness.light,
  ));

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AppStateManager()),
        ChangeNotifierProvider(create: (_) => UserProvider()),
        ChangeNotifierProvider(create: (_) => SettingsProvider()),
        ChangeNotifierProvider(create: (_) => ChecklistProvider()),
        ChangeNotifierProvider(create: (_) => CommunityProvider()),
        ChangeNotifierProvider(create: (_) => ResourceProvider()),
      ],
      child: const UniBridgeApp(),
    ),
  );
}

// =========================
// 1. 상태 관리 (Управление Состоянием)
// =========================

enum UserRole { student, mentor, staff, admin }

class UserProfile {
  final String name;
  final UserRole role;
  final String university;
  UserProfile({required this.name, required this.role, this.university = '서울대학교'}); // Корейский университет
}

class UserProvider extends ChangeNotifier {
  UserProfile _current = UserProfile(name: '홍길동', role: UserRole.student, university: '서울대학교');
  UserProfile get current => _current;

  final List<UserProfile> _mentors = [
    UserProfile(name: '김민수 (경영)', role: UserRole.mentor, university: '고려대학교'),
    UserProfile(name: 'Jessica (언어학)', role: UserRole.mentor, university: '연세대학교'),
    UserProfile(name: '박철수 (공대)', role: UserRole.mentor, university: 'KAIST'),
  ];
  List<UserProfile> get mentors => List.unmodifiable(_mentors);
}

class AppStateManager extends ChangeNotifier {
  bool _isLoading = false;
  String _toastMessage = '';
  bool get isLoading => _isLoading;
  String get toastMessage => _toastMessage;

  void showToast(String message) {
    _toastMessage = message;
    notifyListeners();
    Future.delayed(const Duration(seconds: 3), () {
      _toastMessage = '';
      notifyListeners();
    });
  }

  void setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }
}

class SettingsProvider extends ChangeNotifier {
  ThemeMode _themeMode = ThemeMode.system;
  Locale _locale = const Locale('ko'); // Установлено по умолчанию: Корейский
  ThemeMode get themeMode => _themeMode;
  Locale get locale => _locale;

  SettingsProvider() {
    final box = Hive.box('settings');
    final theme = box.get('themeMode');
    if (theme != null && theme is String) {
      _themeMode = theme == 'dark' ? ThemeMode.dark : theme == 'light' ? ThemeMode.light : ThemeMode.system;
    }
  }

  void setThemeMode(ThemeMode mode) {
    _themeMode = mode;
    Hive.box('settings').put('themeMode', mode == ThemeMode.dark ? 'dark' : mode == ThemeMode.light ? 'light' : 'system');
    notifyListeners();
  }
}

// =========================
// 2. 디자인 및 공통 컴포넌트 (Дизайн и Компоненты)
// =========================

class AppColors {
  static const brandPrimary = Color(0xFF0077CC);
  static const brandAccent = Color(0xFFFF6B6B);
  static const brandSecondary = Color(0xFF00B894);
  static const backgroundLight = Color(0xFFF8FAFC);
  static const backgroundDark = Color(0xFF0E1116);
}

class AppTextStyles {
  static TextStyle get h1 => GoogleFonts.notoSansKr(fontSize: 26, fontWeight: FontWeight.w700);
  static TextStyle get h2 => GoogleFonts.notoSansKr(fontSize: 20, fontWeight: FontWeight.w600);
  static TextStyle get body => GoogleFonts.notoSansKr(fontSize: 16);
  static TextStyle get small => GoogleFonts.notoSansKr(fontSize: 14);
}

class GlassCard extends StatelessWidget {
  final Widget child;
  final EdgeInsets padding;
  final bool isDark;
  const GlassCard({Key? key, required this.child, this.padding = const EdgeInsets.all(16), this.isDark = false})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    final color = isDark ? Colors.black : Colors.white;
    return ClipRRect(
      borderRadius: BorderRadius.circular(18),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: Container(
          decoration: BoxDecoration(
            color: color.withOpacity(0.15),
            border: Border.all(color: color.withOpacity(0.1)),
            borderRadius: BorderRadius.circular(18),
          ),
          padding: padding,
          child: child,
        ),
      ),
    );
  }
}

// =========================
// 3. 체크리스트 공급자 (ChecklistProvider)
// =========================

class ChecklistTask {
  final String title;
  final String category;
  final DateTime? dueDate;
  final String? resourceLink;
  bool isCompleted;

  ChecklistTask({
    required this.title,
    required this.category,
    this.isCompleted = false,
    this.dueDate,
    this.resourceLink,
  });
}

class ChecklistProvider extends ChangeNotifier {
  // ✅ Увеличенное количество задач
  List<ChecklistTask> _tasks = [
    ChecklistTask(title: 'D-2 비자 신청 완료', category: '비자/서류', dueDate: DateTime.now().add(const Duration(days: 30)), resourceLink: 'https://visa.go.kr'),
    ChecklistTask(title: '기숙사 입주 등록 확인', category: '생활/숙소', dueDate: DateTime.now().add(const Duration(days: 15))),
    ChecklistTask(title: '은행 계좌 개설 (외국인 등록증 수령 후)', category: '재정', dueDate: DateTime.now().add(const Duration(days: 40))),
    ChecklistTask(title: '외국인 등록증(ARC) 신청', category: '비자/서류', dueDate: DateTime.now().add(const Duration(days: 90))),
    ChecklistTask(title: '휴대폰 유심칩 개통', category: '생활/통신'),
    ChecklistTask(title: '교통카드(T-money) 구매 및 충전', category: '생활/교통'),
    ChecklistTask(title: '수강 신청 확인 및 시간표 등록', category: '학업', dueDate: DateTime.now().add(const Duration(days: 7))),
    ChecklistTask(title: '대학 내 보건소 위치 확인', category: '건강'),
  ];

  List<ChecklistTask> get tasks => List.unmodifiable(_tasks);

  void toggle(int index) {
    _tasks[index].isCompleted = !_tasks[index].isCompleted;
    notifyListeners();
  }

  void add(String title, String category, DateTime? dueDate, String? link) {
    _tasks.add(ChecklistTask(title: title, category: category, dueDate: dueDate, resourceLink: link));
    notifyListeners();
  }
  
  void loadTemplate(String templateName) {
    _tasks.clear();
    if (templateName == 'Exchange Student') {
      _tasks = [
        ChecklistTask(title: '교환학생 오리엔테이션 참여', category: '학업', dueDate: DateTime.now().add(const Duration(days: 5))),
        ChecklistTask(title: '국제처 담당자와 미팅', category: '학업', dueDate: DateTime.now().add(const Duration(days: 7))),
        ChecklistTask(title: '기숙사 필수 물품 구매', category: '생활/숙소'),
      ];
    }
    notifyListeners();
  }

  List<ChecklistTask> get upcomingTasks => _tasks
      .where((t) => !t.isCompleted && t.dueDate != null)
      .toList()
      ..sort((a, b) => a.dueDate!.compareTo(b.dueDate!));
}

// =========================
// 4. 커뮤니티 공급자 (CommunityProvider)
// =========================

class CommunityComment {
  final String author;
  final String content;
  final DateTime createdAt;
  CommunityComment({required this.author, required this.content, required this.createdAt});
}

class CommunityPost {
  final String author;
  final String content;
  final String category;
  int likes;
  final DateTime createdAt;
  final List<CommunityComment> comments;

  CommunityPost({
    required this.author,
    required this.content,
    required this.category,
    this.likes = 0,
    required this.createdAt,
    List<CommunityComment>? comments,
  }) : comments = comments ?? [];
}

class CommunityProvider extends ChangeNotifier {
  final List<CommunityPost> _posts = [
    CommunityPost(
      author: '김민지',
      content: '처음으로 한국에 와서 친구를 사귀고 싶어요 🥰',
      category: '자유게시판', // Свободная доска
      likes: 5,
      createdAt: DateTime.now().subtract(const Duration(hours: 2)),
      comments: [
        CommunityComment(author: 'Alex', content: '안녕하세요! 저도 신입이에요, 연락해요!', createdAt: DateTime.now().subtract(const Duration(hours: 1))),
      ],
    ),
    CommunityPost(
      author: 'Alex',
      content: 'TOPIK 6급 목표 공부 루틴 공유해요 📚',
      category: '학업/시험', // Учеба/Экзамены
      likes: 8,
      createdAt: DateTime.now().subtract(const Duration(days: 1)),
    ),
  ];

  List<CommunityPost> get posts => List.unmodifiable(_posts);

  void addPost(String author, String content, String category) {
    _posts.insert(
      0,
      CommunityPost(
        author: author,
        content: content,
        category: category,
        createdAt: DateTime.now(),
      ),
    );
    notifyListeners();
  }

  void likePost(int index) {
    _posts[index].likes++;
    notifyListeners();
  }

  void addComment(int postIndex, String author, String content) {
    _posts[postIndex].comments.add(CommunityComment(author: author, content: content, createdAt: DateTime.now()));
    notifyListeners();
  }
}

// =========================
// 5. 자료실 공급자 (ResourceProvider)
// =========================

class Resource {
  final String title;
  final String category;
  final String description;
  final String link;
  final IconData icon;
  Resource({required this.title, required this.category, required this.description, required this.link, required this.icon});
}

class AppArticle {
  final String title;
  final String category;
  final String brief;
  final String content;
  final IconData icon;

  AppArticle({
    required this.title,
    required this.category,
    required this.brief,
    required this.content,
    required this.icon,
  });
}


class ResourceProvider extends ChangeNotifier {
  // ✅ Увеличенное количество внешних ссылок (10)
  final List<Resource> _resources = [
    Resource(title: 'HiKorea 외국인 포털', category: '공공기관', description: '출입국관리 및 비자 업무 공식 웹사이트.', link: 'https://www.hikorea.go.kr/', icon: Icons.gavel),
    Resource(title: '직방/다방 (부동산)', category: '생활 편의', description: '원룸, 오피스텔 등 주거 정보 검색.', link: 'https://zigbang.com', icon: Icons.house),
    Resource(title: 'TOPIK (한국어능력시험)', category: '학업/시험', description: '한국어능력시험 공식 접수 및 정보 제공.', link: 'https://www.topik.go.kr/', icon: Icons.book),
    Resource(title: '서울시 대중교통 정보', category: '교통', description: '지하철, 버스 노선 및 T-Money 사용 가이드.', link: 'https://seoul.go.kr', icon: Icons.directions_bus),
    Resource(title: '국민건강보험 (NHIS)', category: '건강', description: '국가 건강보험 관련 정보 제공.', link: 'https://www.nhis.or.kr/', icon: Icons.medical_services),
    Resource(title: '우체국 (우편/택배)', category: '생활 편의', description: '우편번호 찾기 및 택배 발송 정보.', link: 'https://www.epost.go.kr/', icon: Icons.local_post_office),
    Resource(title: '법제처 (법령정보)', category: '공공기관', description: '한국 법령 및 규정 검색.', link: 'https://www.law.go.kr/', icon: Icons.balance),
    Resource(title: '알바몬/알바천국 (구인)', category: '취업/알바', description: '아르바이트 공고 전문 사이트.', link: 'https://www.albamon.com/', icon: Icons.work_history),
    Resource(title: '네이버 지도/카카오맵', category: '교통', description: '대중교통 길 찾기 및 로드뷰 기능.', link: 'https://map.naver.com/', icon: Icons.map),
    Resource(title: '코레일 (기차 예매)', category: '교통', description: 'KTX 및 일반 열차 예매.', link: 'https://www.letskorail.com/', icon: Icons.train),
  ];
  List<Resource> get resources => List.unmodifiable(_resources);

  // ✅ Увеличенное количество статей (15)
  final List<AppArticle> _articles = [
    AppArticle(
      title: '1. 외국인등록증(ARC) 신청 A to Z', category: '필수 절차',
      brief: '한국 도착 후 90일 이내에 해야 할 가장 중요한 절차.',
      content: 'ARC는 한국에서의 신분증입니다. HiKorea 웹사이트를 통해 사전 방문 예약이 필수이며, 필요 서류(여권, 신청서, 재학증명서, 수수료 등)를 철저히 준비해야 합니다. 미신청 시 벌금이 부과됩니다.',
      icon: Icons.badge,
    ),
    AppArticle(
      title: '2. 통신사 선택 및 유심칩 개통 가이드', category: '생활 필수',
      brief: 'SKT, KT, LGU+ 중 나에게 맞는 통신사와 요금제는?',
      content: '유학생은 ARC가 있어야 장기 요금제 가입이 가능합니다. 단기 체류 시에는 선불 유심을 이용하세요. 캠퍼스 주변 통신사 대리점을 방문하거나 온라인 외국인 전용 몰을 이용할 수 있습니다.',
      icon: Icons.sim_card,
    ),
    AppArticle(
      title: '3. 은행 계좌 개설 및 체크카드 발급', category: '재정 관리',
      brief: 'Woori, Kookmin, Hana 등 주요 은행 이용 방법.',
      content: '대부분의 거래에 은행 계좌가 필요합니다. ARC 수령 전에는 임시 계좌만 개설 가능하며, ARC 수령 후 정식 계좌로 전환됩니다. 인터넷 뱅킹과 모바일 앱 설치는 필수입니다.',
      icon: Icons.account_balance_wallet,
    ),
    AppArticle(
      title: '4. T-Money 교통카드 사용법 및 환승 할인', category: '교통',
      brief: '대중교통을 효율적으로 이용하는 노하우.',
      content: 'T-Money는 편의점이나 지하철역에서 구매 및 충전이 가능합니다. 수도권 내 지하철, 버스 이용 시 30분 내 환승 시 할인이 적용됩니다. 카드를 찍을 때 잔액 확인 필수!',
      icon: Icons.credit_card,
    ),
    AppArticle(
      title: '5. 국민건강보험 자동 가입 및 활용', category: '건강',
      brief: '유학생 건강보험료 납부 및 병원 이용 시 팁.',
      content: '6개월 이상 체류 유학생은 건강보험에 의무 가입됩니다. 보험료는 매달 납부해야 하며, 병원 이용 시 본인 부담금을 제외한 금액을 보험에서 처리해 줍니다. 보험증은 앱으로 확인 가능합니다.',
      icon: Icons.local_hospital,
    ),
    AppArticle(
      title: '6. 한국의 식사 예절 및 공손한 표현', category: '문화/예절',
      brief: '교수님, 선배와 함께 식사할 때 알아야 할 것들.',
      content: '식사 시 숟가락과 젓가락을 동시에 들지 않습니다. 어른이 먼저 수저를 든 후에 식사를 시작합니다. 술을 받을 때는 잔을 두 손으로 받치고, 마실 때는 고개를 돌려 마시는 것이 예의입니다.',
      icon: Icons.diversity_3,
    ),
    AppArticle(
      title: '7. 외국인 유학생 아르바이트 허가 절차', category: '취업/알바',
      brief: 'D-2 비자로 합법적으로 일하는 방법과 시간 제한.',
      content: '유학생은 원칙적으로 아르바이트를 할 수 있으나, 출입국관리사무소의 사전 허가(D-2-7)가 필수입니다. 학기 중에는 주당 20시간, 방학 중에는 시간 제한이 완화됩니다. 위반 시 강제 출국 사유가 될 수 있습니다.',
      icon: Icons.work,
    ),
    AppArticle(
      title: '8. 필수 생활 앱 10가지 추천', category: '기술/앱',
      brief: '한국 생활의 효율을 높여주는 유용한 앱 모음.',
      content: '**카카오톡**(메신저), **네이버 지도**(길찾기), **쿠팡**(쇼핑), **배달의민족**(음식 배달), **번개장터**(중고거래), **파파고**(번역) 등은 필수로 설치해야 합니다.',
      icon: Icons.phone_android,
    ),
    AppArticle(
      title: '9. 한국 대학교 수강 신청 성공 전략', category: '학업',
      brief: '경쟁이 치열한 인기 강의를 잡는 팁.',
      content: '미리 시간표를 짜고 예비 수강 신청 기간에 연습하세요. 서버 시간이 정확한지 확인하고, 수강 신청 당일에는 학교 전산망이 아닌 모바일로 접속하는 것이 유리할 수 있습니다.',
      icon: Icons.school),
    AppArticle(
      title: '10. 기숙사 vs 자취, 장단점 비교', category: '생활/숙소',
      brief: '숙소 선택 시 고려해야 할 사항.',
      content: '기숙사: 편리성, 저렴한 비용, 친구 사귀기 쉬움. 통금과 규칙이 엄격함. 자취: 자유로움, 넓은 공간. 높은 보증금/월세, 공과금 별도, 계약 및 이사가 복잡함.',
      icon: Icons.apartment,
    ),
    AppArticle(
      title: '11. 한국어 튜터링/언어 교환 프로그램', category: '학업/교류',
      brief: '언어 능력을 향상시키기 위한 효과적인 방법.',
      content: '학교 국제 교류처나 커뮤니티 게시판을 통해 언어 교환 친구를 구하세요. 한국인 친구에게 한국어를 배우고, 대신 친구에게 모국어를 가르쳐 줄 수 있습니다.',
      icon: Icons.translate,
    ),
    AppArticle(
      title: '12. 중고 물품 거래 안전 수칙', category: '생활 편의',
      brief: '중고거래 앱 이용 시 사기를 피하는 방법.',
      content: '가급적 직거래를 하고, 거래 전에 물품 상태를 꼼꼼히 확인하세요. 계좌번호 대신 안전거래 서비스를 이용하거나, 판매자 평가를 확인하는 것이 중요합니다.',
      icon: Icons.swap_horiz,
    ),
    AppArticle(
      title: '13. 공과금 (전기, 가스, 수도) 납부 방법', category: '생활 필수',
      brief: '자취생이 알아야 할 요금 납부 절차.',
      content: '고지서가 우편함에 도착하면 은행 앱이나 ATM, 편의점을 통해 납부할 수 있습니다. 전기, 가스 요금은 계절별로 크게 변동될 수 있으니 사용량을 주기적으로 확인하세요.',
      icon: Icons.lightbulb_outline,
    ),
    AppArticle(
      title: '14. 재난 발생 시 행동 요령', category: '안전',
      brief: '지진, 화재 등 비상 상황 시 대처법.',
      content: '긴급 전화번호 119(소방/구급), 112(경찰)를 숙지하고, 대피소 위치를 미리 파악하세요. 화재 시에는 엘리베이터 대신 계단을 이용하고, 낮은 자세로 이동해야 합니다.',
      icon: Icons.crisis_alert,
    ),
    AppArticle(
      title: '15. 지도 앱 활용 팁 (Naver/Kakao Map)', category: '교통',
      brief: '해외 지도 앱보다 네이버/카카오 지도를 써야 하는 이유.',
      content: '한국에서는 Google 지도보다 Naver Map이나 Kakao Map이 대중교통 정보(실시간 도착 정보, 버스 노선 등)를 훨씬 정확하게 제공합니다. 앱에서 한국어로 검색하는 연습을 하세요.',
      icon: Icons.map_outlined,
    ),
  ];
  List<AppArticle> get articles => List.unmodifiable(_articles);
}


// =========================
// 6. 화면 (Экраны)
// =========================

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final checklist = context.watch<ChecklistProvider>();
    final upcoming = checklist.upcomingTasks;

    final completed = checklist.tasks.where((t) => t.isCompleted).length;
    final total = checklist.tasks.length;
    final progress = total == 0 ? 0.0 : completed / total;
    final user = context.watch<UserProvider>().current;

    return Scaffold(
      appBar: AppBar(title: const Text('홈')), // 홈 - Главная
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('${user.name}님, 유니브리지에 오신 것을 환영합니다! 🌟', // Приветствие
                style: AppTextStyles.h1.copyWith(color: AppColors.brandPrimary)),
            const SizedBox(height: 20),

            // 진행 상황 (Прогресс)
            Text('나의 진행 상황 ($completed/$total)', style: AppTextStyles.h2),
            const SizedBox(height: 10),
            GlassCard(
              child: Column(
                children: [
                  LinearProgressIndicator(
                    value: progress,
                    color: AppColors.brandSecondary,
                    minHeight: 12,
                  ),
                  const SizedBox(height: 10),
                  Text('${(progress * 100).toInt()}% 완료', style: AppTextStyles.small), // % завершено
                ],
              ),
            ),
            const SizedBox(height: 30),

            // 다가오는 작업 (Предстоящие задачи)
            Text('다가오는 중요 작업 🗓️', style: AppTextStyles.h2),
            const SizedBox(height: 10),
            if (upcoming.isEmpty)
              Text('다가오는 날짜 지정된 작업이 없습니다.', style: AppTextStyles.body)
            else
              ...upcoming.take(3).map((task) => Padding(
                    padding: const EdgeInsets.only(bottom: 8.0),
                    child: GlassCard(
                      padding: const EdgeInsets.all(12),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Flexible(child: Text(task.title, style: AppTextStyles.body)),
                          Text(
                              'D-${task.dueDate!.difference(DateTime.now()).inDays}',
                              style: AppTextStyles.small.copyWith(color: AppColors.brandAccent)),
                        ],
                      ),
                    ),
                  )),
          ],
        ),
      ),
    );
  }
}

class ChecklistScreen extends StatelessWidget {
  const ChecklistScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ChecklistProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('필수 체크리스트'), // Обязательный чеклист
        actions: [
          PopupMenuButton<String>(
            onSelected: (value) => provider.loadTemplate(value),
            itemBuilder: (context) => [
              const PopupMenuItem(value: 'Exchange Student', child: Text('템플릿 불러오기: 교환학생')), // Загрузить шаблон
              const PopupMenuItem(value: 'Graduate Student', child: Text('템플릿 불러오기: 대학원생 (준비 중)')),
            ],
            icon: const Icon(Icons.download_for_offline),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showAddTaskDialog(context, provider),
        child: const Icon(Icons.add),
      ),
      body: provider.tasks.isEmpty
          ? const Center(child: Text('작업이 없습니다. + 버튼을 눌러 추가하거나 템플릿을 불러오세요.')) // Нет задач
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: provider.tasks.length,
              itemBuilder: (_, i) {
                final task = provider.tasks[i];
                final daysLeft = task.dueDate?.difference(DateTime.now()).inDays;
                return ListTile(
                  leading: Checkbox(value: task.isCompleted, onChanged: (_) => provider.toggle(i)),
                  title: Text(
                    task.title,
                    style: task.isCompleted ? const TextStyle(decoration: TextDecoration.lineThrough, color: Colors.grey) : null,
                  ),
                  subtitle: Text(
                    '${task.category}${daysLeft != null ? ' | D-${daysLeft}' : ''}',
                    style: AppTextStyles.small.copyWith(color: task.isCompleted ? Colors.grey : AppColors.brandSecondary),
                  ),
                  trailing: task.resourceLink != null
                      ? IconButton(
                          icon: const Icon(Icons.link, size: 18),
                          onPressed: () => context.read<AppStateManager>().showToast("링크 열기: ${task.resourceLink}"),
                        )
                      : null,
                );
              },
            ),
    );
  }

  void _showAddTaskDialog(BuildContext context, ChecklistProvider provider) {
    final controller = TextEditingController();
    final categoryController = TextEditingController(text: '개인');
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('새 작업 추가'), // Новая задача
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(controller: controller, decoration: const InputDecoration(labelText: '작업 제목')), // Название
            TextField(controller: categoryController, decoration: const InputDecoration(labelText: '카테고리')), // Категория
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              provider.add(controller.text, categoryController.text, null, null);
              Navigator.pop(context);
            },
            child: const Text('추가'), // Добавить
          ),
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('취소')), // Отмена
        ],
      ),
    );
  }
}

class CommunityScreen extends StatelessWidget {
  const CommunityScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final provider = context.watch<CommunityProvider>();
    return Scaffold(
      appBar: AppBar(
        title: const Text('커뮤니티'), // Сообщество
        actions: [
          IconButton(
            icon: const Icon(Icons.add_comment_outlined),
            onPressed: () => _showNewPostDialog(context, provider),
          )
        ],
      ),
      body: provider.posts.isEmpty
          ? const Center(child: Text('게시물이 없습니다. ✨ 첫 글을 작성해보세요!')) // Нет публикаций
          : ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: provider.posts.length,
              itemBuilder: (context, index) {
                final post = provider.posts[index];
                return _PostCard(post: post, index: index);
              },
            ),
    );
  }

  void _showNewPostDialog(BuildContext context, CommunityProvider provider) {
    final authorController = TextEditingController(text: context.read<UserProvider>().current.name);
    final contentController = TextEditingController();
    final categoryController = TextEditingController(text: '자유게시판');

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('새 게시글 작성'), // Создать публикацию
        content: SingleChildScrollView(
          child: Column(
            children: [
              TextField(controller: authorController, decoration: const InputDecoration(labelText: '작성자', enabled: false)), // Автор
              TextField(controller: contentController, maxLines: 3, decoration: const InputDecoration(labelText: '내용')), // Содержание
              TextField(controller: categoryController, decoration: const InputDecoration(labelText: '카테고리 (태그)')), // Категория
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () {
              if (contentController.text.isNotEmpty) {
                provider.addPost(authorController.text, contentController.text, categoryController.text);
                Navigator.pop(context);
              }
            },
            child: const Text('등록'), // Опубликовать
          ),
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('취소')), // Отмена
        ],
      ),
    );
  }
}

class _PostCard extends StatelessWidget {
  final CommunityPost post;
  final int index;
  const _PostCard({required this.post, required this.index});

  @override
  Widget build(BuildContext context) {
    final provider = context.read<CommunityProvider>();
    
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      margin: const EdgeInsets.symmetric(vertical: 8),
      elevation: 3,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const CircleAvatar(radius: 12, child: Icon(Icons.person, size: 16)),
                const SizedBox(width: 8),
                Text(post.author, style: AppTextStyles.h2.copyWith(fontSize: 18, color: AppColors.brandPrimary)),
                const Spacer(),
                Text(
                  '${post.createdAt.hour}시 ${post.createdAt.minute.toString().padLeft(2, '0')}분', // Время (XX시 YY분)
                  style: AppTextStyles.small.copyWith(color: Colors.grey),
                ),
              ],
            ),
            const Divider(height: 16),
            Text(post.content, style: AppTextStyles.body),
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Chip(
                  label: Text(post.category),
                  backgroundColor: AppColors.brandSecondary.withOpacity(0.1),
                  labelStyle: AppTextStyles.small.copyWith(color: AppColors.brandSecondary),
                ),
                Row(
                  children: [
                    IconButton(
                      icon: Icon(Icons.favorite, color: post.likes > 0 ? AppColors.brandAccent : Colors.grey),
                      onPressed: () => provider.likePost(index),
                      iconSize: 20,
                    ),
                    Text('${post.likes}'),
                    IconButton(
                      icon: const Icon(Icons.comment_outlined),
                      onPressed: () => _showCommentsDialog(context, post, index),
                      iconSize: 20,
                    ),
                    Text('${post.comments.length}'),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void _showCommentsDialog(BuildContext context, CommunityPost post, int postIndex) {
    final commentController = TextEditingController();
    final provider = context.read<CommunityProvider>();
    final currentUser = context.read<UserProvider>().current;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) {
        return Padding(
          padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
          child: Container(
            height: MediaQuery.of(context).size.height * 0.6,
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                Text('댓글 (${post.comments.length})', style: AppTextStyles.h2), // Комментарии
                const Divider(),
                Expanded(
                  child: post.comments.isEmpty
                      ? const Center(child: Text('댓글이 아직 없습니다.')) // Нет комментариев
                      : ListView.builder(
                          itemCount: post.comments.length,
                          itemBuilder: (context, i) {
                            final comment = post.comments[i];
                            return ListTile(
                              leading: const CircleAvatar(radius: 12, child: Icon(Icons.chat_bubble_outline, size: 16)),
                              title: Text(comment.author, style: AppTextStyles.small.copyWith(fontWeight: FontWeight.bold)),
                              subtitle: Text(comment.content),
                            );
                          },
                        ),
                ),
                const Divider(),
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: commentController,
                        decoration: const InputDecoration(hintText: '댓글 작성...'), // Написать комментарий
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.send, color: AppColors.brandPrimary),
                      onPressed: () {
                        if (commentController.text.isNotEmpty) {
                          provider.addComment(postIndex, currentUser.name, commentController.text);
                          commentController.clear();
                        }
                      },
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class ArticleScreen extends StatelessWidget {
  final AppArticle article;
  const ArticleScreen({super.key, required this.article});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('가이드: ${article.title}')), // Гайд
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Chip(
              label: Text(article.category),
              backgroundColor: AppColors.brandSecondary.withOpacity(0.1),
              labelStyle: AppTextStyles.small.copyWith(color: AppColors.brandSecondary),
              avatar: Icon(article.icon, size: 16, color: AppColors.brandSecondary),
            ),
            const SizedBox(height: 10),
            Text(article.title, style: AppTextStyles.h1.copyWith(fontSize: 24)),
            const Divider(height: 30),
            Text(article.content, style: AppTextStyles.body.copyWith(height: 1.5)),
            const SizedBox(height: 50),
            Center(child: Text('--- 기사 끝 ---', style: AppTextStyles.small.copyWith(color: Colors.grey))), // Конец статьи
          ],
        ),
      ),
    );
  }
}

class ResourcesScreen extends StatelessWidget {
  const ResourcesScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ResourceProvider>();
    return Scaffold(
      appBar: AppBar(title: const Text('가이드 및 자료실 📚')), // Гайд и Ресурсы
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // --- 가이드 기사 (Статьи-гайды) ---
            Text('필수 정착 가이드 (${provider.articles.length}개)', style: AppTextStyles.h2), // Гайды для новичков
            const SizedBox(height: 10),
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: provider.articles.length,
              itemBuilder: (context, index) {
                final article = provider.articles[index];
                return Card(
                  margin: const EdgeInsets.symmetric(vertical: 8),
                  child: ListTile(
                    leading: Icon(article.icon, color: AppColors.brandAccent),
                    title: Text(article.title, style: AppTextStyles.body.copyWith(fontWeight: FontWeight.w500)),
                    subtitle: Text(article.brief, style: AppTextStyles.small),
                    trailing: const Icon(Icons.arrow_forward_ios),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => ArticleScreen(article: article)),
                      );
                    },
                  ),
                );
              },
            ),
            const Divider(height: 30),

            // --- 외부 링크 (Внешние ссылки) ---
            Text('중요 외부 기관 및 서비스 링크 (${provider.resources.length}개)', style: AppTextStyles.h2), // Важные ссылки
            const SizedBox(height: 10),
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: provider.resources.length,
              itemBuilder: (context, index) {
                final resource = provider.resources[index];
                return Card(
                  margin: const EdgeInsets.symmetric(vertical: 8),
                  child: ListTile(
                    leading: Icon(resource.icon, color: AppColors.brandPrimary),
                    title: Text(resource.title, style: AppTextStyles.body.copyWith(fontWeight: FontWeight.w500)),
                    subtitle: Text(resource.description, style: AppTextStyles.small),
                    trailing: const Icon(Icons.open_in_new),
                    onTap: () => context.read<AppStateManager>().showToast("링크 열기: ${resource.link}"),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class MentorshipScreen extends StatelessWidget {
  const MentorshipScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final mentors = context.watch<UserProvider>().mentors;
    return Scaffold(
      appBar: AppBar(title: const Text('멘토 연결 🧑‍🤝‍🧑')), // Менторство
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('경험 많은 멘토 찾기', style: AppTextStyles.h2), // Найти ментора
            const SizedBox(height: 10),
            Text('전공 및 학교 생활에 대한 조언을 얻을 수 있는 멘토에게 연락해보세요.', style: AppTextStyles.body),
            const Divider(height: 30),
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: mentors.length,
              itemBuilder: (context, index) {
                final mentor = mentors[index];
                return Card(
                  margin: const EdgeInsets.symmetric(vertical: 8),
                  child: ListTile(
                    leading: const CircleAvatar(child: Icon(Icons.school)),
                    title: Text(mentor.name, style: AppTextStyles.body.copyWith(fontWeight: FontWeight.bold)),
                    subtitle: Text(mentor.university, style: AppTextStyles.small),
                    trailing: ElevatedButton(
                      onPressed: () => context.read<AppStateManager>().showToast("${mentor.name} 멘토에게 채팅 요청"), // Запросить чат
                      style: ElevatedButton.styleFrom(backgroundColor: AppColors.brandSecondary),
                      child: const Text('연결 요청', style: TextStyle(color: Colors.white)), // Запросить связь
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final user = context.watch<UserProvider>().current;
    final settings = context.watch<SettingsProvider>();
    final isDark = settings.themeMode == ThemeMode.dark;

    return Scaffold(
      appBar: AppBar(title: const Text('프로필 및 설정')), // Профиль и настройки
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const CircleAvatar(radius: 45, backgroundImage: AssetImage('assets/profile_placeholder.png')),
            const SizedBox(height: 12),
            Text(user.name, style: AppTextStyles.h1),
            Text('역할: ${user.role.name} | 소속: ${user.university}', style: AppTextStyles.body), // Роль | Принадлежность
            const Divider(height: 30),
            GlassCard(
              isDark: isDark,
              child: Column(
                children: [
                  ListTile(
                    leading: const Icon(Icons.dark_mode),
                    title: Text(isDark ? '라이트 모드로 전환' : '다크 모드로 전환'), // Переключить на Light/Dark
                    trailing: Switch(
                      value: isDark,
                      onChanged: (val) => settings.setThemeMode(val ? ThemeMode.dark : ThemeMode.light),
                      activeColor: AppColors.brandPrimary,
                    ),
                  ),
                  const Divider(),
                  ListTile(
                    leading: const Icon(Icons.language),
                    title: const Text('언어 설정 (한국어)'), // Язык (Корейский)
                    subtitle: const Text('현재 언어: 한국어'),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 10),
            ListTile(
              leading: const Icon(Icons.logout, color: AppColors.brandAccent),
              title: const Text('로그아웃', style: TextStyle(color: AppColors.brandAccent)), // Выход
              onTap: () => context.read<AppStateManager>().showToast('로그아웃 되었습니다.'),
            ),
          ],
        ),
      ),
    );
  }
}

// =========================
// 7. 앱 루트 (Корень приложения)
// =========================

class UniBridgeApp extends StatefulWidget {
  const UniBridgeApp({super.key});
  @override
  State<UniBridgeApp> createState() => _UniBridgeAppState();
}

class _UniBridgeAppState extends State<UniBridgeApp> {
  int _selectedIndex = 0;
  final _screens = const [
    DashboardScreen(),
    ChecklistScreen(),
    CommunityScreen(),
    ResourcesScreen(),
    MentorshipScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    final settings = context.watch<SettingsProvider>();
    final appState = context.watch<AppStateManager>();

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: '유니브리지 (UniBridge)',
      themeMode: settings.themeMode,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: AppColors.brandPrimary, brightness: Brightness.light),
        textTheme: GoogleFonts.notoSansKrTextTheme(Theme.of(context).textTheme),
        useMaterial3: true,
        appBarTheme: const AppBarTheme(backgroundColor: AppColors.brandPrimary, foregroundColor: Colors.white),
      ),
      darkTheme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: AppColors.brandPrimary, brightness: Brightness.dark),
        textTheme: GoogleFonts.notoSansKrTextTheme(ThemeData.dark().textTheme),
        useMaterial3: true,
      ),
      locale: settings.locale,
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: const [Locale('ko'), Locale('en')],
      home: Stack(
        children: [
          Scaffold(
            body: _screens[_selectedIndex],
            bottomNavigationBar: NavigationBar(
              selectedIndex: _selectedIndex,
              onDestinationSelected: (i) => setState(() => _selectedIndex = i),
              destinations: const [
                NavigationDestination(icon: Icon(Icons.home_outlined), label: '홈'), // Главная
                NavigationDestination(icon: Icon(Icons.check_circle_outline), label: '체크리스트'), // Чеклист
                NavigationDestination(icon: Icon(Icons.forum_outlined), label: '커뮤니티'), // Сообщество
                NavigationDestination(icon: Icon(Icons.map_outlined), label: '자료실'), // Ресурсы/Материалы
                NavigationDestination(icon: Icon(Icons.people_alt_outlined), label: '멘토'), // Менторы
                NavigationDestination(icon: Icon(Icons.person_outline), label: '프로필'), // Профиль
              ],
            ),
          ),
          if (appState.isLoading)
            const Center(
              child: CircularProgressIndicator(valueColor: AlwaysStoppedAnimation<Color>(AppColors.brandPrimary)),
            ),
          if (appState.toastMessage.isNotEmpty)
            Positioned(
              bottom: 80,
              left: 20,
              right: 20,
              child: Center(
                child: GlassCard(
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                  child: Text(appState.toastMessage, style: TextStyle(color: settings.themeMode == ThemeMode.dark ? Colors.white : Colors.black)),
                  isDark: settings.themeMode == ThemeMode.dark,
                ),
              ),
            ),
        ],
      ),
    );
  }
}