import 'package:flutter/material.dart';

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

  final List<AppArticle> _articles = [
  AppArticle(
    title: '1. 외국인등록증(ARC) 신청 A to Z: 절차, 서류, 꿀팁',
    category: '필수 절차',
    brief: '한국 도착 후 90일 이내, 반드시 해야 하는 첫 행정 절차. 놓치면 벌금부터 비자 연장 불이익까지!',
    content: 'ARC(Alien Registration Card)는 한국에서의 “법적 신분증”으로, 은행 계좌 개설, 통신사 가입, 아르바이트 허가 등 거의 모든 절차에 필수입니다.\n\n📍 신청 절차:\n1️⃣ HiKorea(하이코리아) 웹사이트에서 관할 출입국·외국인청(사무소) 예약 — 예약 경쟁이 심하므로 도착 즉시 예약 필수!\n2️⃣ 필요 서류: 여권, 통합신청서(HiKorea 양식), 증명사진(3.5x4.5cm), 재학증명서, 등록금 납부 확인서, 거주지 입증 서류(기숙사 확인서 또는 임대차 계약서), 수수료 30,000원.\n\n💡 TIP: 예약 날짜까지 여유가 없다면, 가까운 출입국 사무소를 직접 방문해 “비상 예약 슬롯” 여부를 문의해보세요. 일부 지역은 현장 대기 접수를 허용하기도 합니다.\n\n🏠 주소 변경 시 주의: 이사 후 14일 이내에 반드시 신고해야 하며, 미신고 시 벌금이 부과될 수 있습니다.',
    icon: Icons.badge,
  ),
  AppArticle(
    title: '2. 통신사 선택 및 유심칩 개통 완벽 가이드',
    category: '생활 필수',
    brief: '한국의 빠르고 복잡한 통신 시장, 외국인에게 딱 맞는 요금제 고르는 법!',
    content: '한국의 통신망은 세계 최고 수준입니다. 하지만 외국인에게는 개통 절차가 까다로울 수 있습니다.\n\n📞 통신사 종류:\n- 메이저 3사 (SKT, KT, LGU+): 안정적 품질과 전국 커버리지, 그러나 요금이 비쌉니다.\n- 알뜰폰(MVNO): 3사 망을 그대로 사용하지만 요금이 절반 수준. ARC 수령 후 가입 가능.\n\n🪪 개통 시기별 전략:\n- ARC 이전: 공항, 편의점, 또는 공항 내 부스에서 ‘선불 유심’ 구매. (예: SKT Prepaid, LG U+ Prepaid)\n- ARC 이후: 정식 후불 요금제 가입 가능. 학교 근처 대리점 방문 or KT Olleh 외국인몰 등 영어 지원 사이트 이용.\n\n⚠️ 주의: 후불 요금제 가입 시 여권 + ARC + 본인 명의 은행 계좌가 반드시 필요합니다.\n\n💡 꿀팁: 알뜰폰은 통신사별로 “영문 지원” 앱이 다르므로, 한국어가 어렵다면 영어 상담이 가능한 업체를 선택하세요 (예: EG SIM, Chingu Mobile).',
    icon: Icons.sim_card,
  ),
  AppArticle(
    title: '3. 은행 계좌 개설 및 체크카드 발급: 재정 관리 시작!',
    category: '재정 관리',
    brief: '계좌 없이는 아무것도 못 한다! 유학생에게 맞는 은행 선택 꿀팁까지.',
    content: '한국의 대부분의 결제, 급여, 학비 납부는 은행 계좌를 통해 이루어집니다.\n\n🏦 계좌 개설 절차:\n1️⃣ ARC 전: 여권으로 “임시 계좌” 개설 가능하지만, 이체 한도는 매우 낮습니다 (보통 하루 100만원).\n2️⃣ ARC 후: 은행 방문 → ARC 제출 → “정식 계좌”로 전환 시 이체 한도 확대.\n\n💳 추천 은행:\n- 우리은행: 대부분 학교 내에 지점 보유.\n- 신한은행: 영어 앱 지원 우수.\n- 국민은행(KB): 외국인 대상 안내가 친절.\n\n📱 모바일 뱅킹 팁: 대부분 앱이 영어를 지원하며, 송금/자동이체 설정이 매우 간단합니다.\n\n💡 실전 팁: 월세 납부나 아르바이트 급여를 받을 때는 ‘자동이체 영수증’을 저장해 두세요. 비자 연장 시 소득 증빙 자료로 활용할 수 있습니다.',
    icon: Icons.account_balance_wallet,
  ),
  AppArticle(
    title: '4. T-Money 교통카드 사용법 및 환승 할인 노하우',
    category: '교통',
    brief: '버스, 지하철, 택시까지 한 장으로! 환승 할인까지 챙기자.',
    content: 'T-Money 카드는 전국 어디서나 사용할 수 있는 통합 교통카드입니다.\n\n🚉 구매 & 충전:\n- 편의점(GS25, CU, 7-Eleven) 또는 지하철역 매표소에서 구매 가능.\n- 충전은 현금 or 카드로 가능 (일부 앱에서 모바일 충전 지원).\n\n💸 환승 할인:\n- 수도권 기준: 30분 이내 환승 시 추가 요금 면제 또는 할인.\n- 단, 하차 시 꼭 카드 태그 해야 환승 기록이 적용됩니다.\n\n📲 모바일 T-Money: NFC 기능이 있는 스마트폰이라면 앱을 통해 교통카드를 휴대폰 안에 저장해 사용할 수 있습니다.\n\n💡 추가 팁: 편의점 결제, 택시 요금, 일부 자판기에서도 사용 가능합니다. 잔액은 “T-Money 잔액조회” 앱으로 확인하세요.',
    icon: Icons.credit_card,
  ),
  AppArticle(
    title: '5. 국민건강보험 자동 가입 및 병원 이용법',
    category: '건강',
    brief: '유학생 건강보험료 납부와 병원 방문 시 절약 꿀팁!',
    content: '6개월 이상 체류하는 외국인 유학생(D-2, D-4)은 국민건강보험에 자동 가입됩니다. 이는 의료비 부담을 줄이기 위한 제도입니다.\n\n💰 보험료:\n- 유학생은 표준 금액의 약 50% 수준을 납부합니다.\n- 미납 시 보험 효력 중단 및 비자 연장 불이익 발생 가능.\n\n🏥 병원 이용법:\n- 병원 방문 시 ARC 또는 건강보험증(모바일 앱) 제시.\n- 진료비의 약 30~40%만 본인 부담 (비급여 항목 제외).\n\n💡 TIP: 감기나 경미한 질병은 대형병원보다 “의원(Clinic)” 방문이 빠르고 저렴합니다.\n\n📱 유용 앱: 국민건강보험공단(NHIS) 앱에서 납부 내역과 자격 상태 확인 가능.',
    icon: Icons.local_hospital,
  ),
  AppArticle(
    title: '6. 한국의 식사 예절 및 공손한 표현',
    category: '문화/예절',
    brief: '교수님, 선배와의 식사 자리에서 실수하지 않기 위한 매너 가이드.',
    content: '한국의 식사 문화는 “함께 먹는 시간”을 중시합니다.\n\n🍚 기본 예절:\n- 밥그릇과 국그릇을 들지 않습니다.\n- 어른이 수저를 들기 전에는 먼저 먹지 않습니다.\n- 숟가락은 밥과 국, 젓가락은 반찬용.\n\n🍶 음주 예절:\n- 어른이 따라주는 술은 두 손으로 받기.\n- 마실 때는 고개를 살짝 돌려 마시기.\n\n🗣️ 공손한 표현:\n- 식사 전: “잘 먹겠습니다”\n- 식사 후: “잘 먹었습니다”\n\n💡 보너스 팁: 젓가락을 밥 위에 꽂는 행동은 금기입니다. 제사 때만 하는 행위로 무례하게 여겨집니다.',
    icon: Icons.diversity_3,
  ),
  AppArticle(
    title: '7. 유학생 아르바이트 허가 절차 및 근무 제한',
    category: '취업/알바',
    brief: '합법적으로 일하기 위한 허가 절차와 주당 근무시간 기준!',
    content: '유학생(D-2 비자)은 반드시 출입국관리사무소의 “시간제 취업 허가”를 받아야 근무할 수 있습니다.\n\n📄 신청 조건:\n- TOPIK 3급 이상 또는 학교 발급 한국어능력 확인서.\n- 학점 기준 충족 (보통 C 이상).\n\n🪪 필요 서류: 여권, ARC, 성적증명서, 고용주 확인서, 신청서.\n\n🕒 근무 제한:\n- 학기 중: 주당 20시간 (대학원생은 30시간까지)\n- 방학 중: 주당 40시간 이상 가능.\n\n⚠️ 주의: 허가 없이 근무하거나 시간 초과 시 벌금 또는 강제 출국 사유가 될 수 있습니다.\n\n💡 팁: 교내 근로장학생은 별도 허가 없이 가능하므로 적극 활용하세요.',
    icon: Icons.work,
  ),
  AppArticle(
    title: '8. 한국 생활 필수 앱 TOP 10',
    category: '기술/앱',
    brief: '유학생의 삶을 10배 편하게 만들어줄 필수 앱 리스트!',
    content: '한국 생활은 앱으로 시작해 앱으로 끝납니다.\n\n📱 커뮤니케이션 & 지도:\n- 카카오톡: 국민 메신저.\n- 네이버/카카오 지도: 길찾기, 대중교통 정보, 실시간 버스.\n\n🛒 생활 편의:\n- 쿠팡: 로켓배송으로 하루만에 물품 수령.\n- 배달의민족/요기요: 음식 배달 대표 앱.\n- 당근마켓: 동네 중고 거래.\n\n🗣️ 언어 & 번역:\n- Papago: 네이버 번역, 한국어 번역 정확도 최고.\n\n💡 팁: 대부분의 앱은 본인 인증이 필요하므로, 통신사 개통 시 본인 인증 가능 여부를 꼭 확인하세요.',
    icon: Icons.phone_android,
  ),
  AppArticle(
    title: '9. 한국 대학교 수강신청 완벽 전략',
    category: '학업',
    brief: '인기 강의 잡는 속도전! 완벽 준비로 승리하자.',
    content: '수강신청은 진짜 “전쟁”입니다.\n\n🔥 성공 전략:\n1️⃣ 강의계획서 미리 확인 & 시간표 시뮬레이션.\n2️⃣ 예비 신청 기간에 시스템 테스트.\n3️⃣ 서버 시간 정확히 맞추기 (한국표준과학연구원 사이트 참고).\n4️⃣ 클릭 타이밍: 시작 1초 전 클릭.\n\n💡 추가 팁: 인기 과목 실패 시 “정정 기간”이나 “폐강 대기” 기회를 노리세요. 많은 학생이 과목을 취소합니다.',
    icon: Icons.school,
  ),
  AppArticle(
    title: '10. 기숙사 vs 자취: 어떤 선택이 나에게 맞을까?',
    category: '생활/숙소',
    brief: '비용, 자유, 안전성까지 고려한 현실적인 비교 가이드.',
    content: '🏠 기숙사 (Dormitory):\n- 장점: 저렴한 비용, 안전, 통학 편리.\n- 단점: 통금, 규칙, 개인공간 부족.\n\n🏢 자취 (Off-Campus Housing):\n- 장점: 자유로움, 요리 가능, 독립적.\n- 단점: 보증금, 공과금 부담, 계약 절차 복잡.\n\n💡 추천: 첫 학기는 기숙사 → 한국 생활 적응 후 자취로 전환.',
    icon: Icons.apartment,
  ),
  AppArticle(
    title: '11. 한국어 튜터링 & 언어 교환 100% 활용법',
    category: '학업/교류',
    brief: '언어 실력 향상과 현지 친구 사귀는 가장 좋은 방법!',
    content: '한국어 실력 향상과 문화 이해를 동시에 얻는 최고의 방법!\n\n🤝 활용 채널:\n- 학교 국제교류처: “한국어 버디” 프로그램 참여.\n- 앱: HelloTalk, Tandem, Meetup.\n- 커뮤니티: 캠퍼스 게시판, SNS 그룹.\n\n💡 팁: 단순 대화보다 주제 중심(예: 음식, 드라마, 뉴스) 대화를 정해 지속적으로 교류하면 효과가 빠릅니다.',
    icon: Icons.translate,
  ),
  AppArticle(
    title: '12. 중고 거래 안전 수칙 & 절약 꿀팁',
    category: '생활 편의',
    brief: '사기를 피하고 똑똑하게 거래하는 방법.',
    content: '📦 대표 앱: 당근마켓, 번개장터, 헬로마켓.\n\n✅ 안전 수칙:\n1️⃣ 직거래 우선, 가능하면 카페 등 공공장소.\n2️⃣ “안전결제(에스크로)” 사용.\n3️⃣ 이름이 다른 계좌는 주의!\n4️⃣ 판매자 매너온도 확인.\n\n💡 팁: 택배 거래 시 물품 상태 사진/영상 기록 남기기.',
    icon: Icons.swap_horiz,
  ),
  AppArticle(
    title: '13. 공과금 납부 & 절약 꿀팁',
    category: '생활 필수',
    brief: '자취생이라면 반드시 알아야 할 납부 방법과 에너지 절약법.',
    content: '📬 납부 방법:\n- 고지서 → 은행 앱, ATM, 편의점 납부 가능.\n- 자동이체 설정 시 연체 방지.\n\n💡 절약 꿀팁:\n- 전기: 사용 안 하는 콘센트 뽑기.\n- 가스: 외출 모드 사용.\n- 수도: 누수 여부 정기 확인.\n\n📱 앱: 한전(Kepco), 도시가스사 앱에서 요금 확인 가능.',
    icon: Icons.lightbulb_outline,
  ),
  AppArticle(
    title: '14. 재난 발생 시 행동 요령 & 긴급 번호',
    category: '안전',
    brief: '예상치 못한 비상 상황에서도 침착하게 대처하기.',
    content: '⚠️ 긴급 번호:\n- 119: 화재·응급·구급\n- 112: 범죄·경찰\n- 1330: 외국인 다국어 상담\n\n🚨 대처법:\n- 지진: 탁자 밑으로, 엘리베이터 X.\n- 화재: 젖은 수건으로 입·코 가리기.\n\n📱 추천 앱: “안전디딤돌” — 재난 문자 수신, 대피소 안내.',
    icon: Icons.crisis_alert,
  ),
  AppArticle(
    title: '15. 네이버/카카오 지도 200% 활용법',
    category: '교통',
    brief: 'Google 지도보다 10배 정확한 로컬 내비게이션 앱!',
    content: '🗺️ 왜 써야 하나?\n- 실시간 교통, 버스 도착 정보 정확.\n- 좁은 골목, 건물 입구까지 표시.\n\n💡 활용 팁:\n- “편의점”, “약국” 등 한국어 검색 시 정확도 ↑\n- 카카오맵: 택시 호출(KakaoT) 연동 편리.\n- 네이버지도: 블로그 리뷰, 맛집 정보 연동 강력.\n\n🚶 보너스: “로드뷰”로 실제 거리 미리 확인 가능!',
    icon: Icons.map_outlined,
  ),
];

  List<AppArticle> get articles => List.unmodifiable(_articles);

  String? getArticleContent(String title) {
    return _articles.firstWhere((e) => e.title == title, orElse: () => AppArticle(title: '', category: '', brief: '', content: '내용을 찾을 수 없습니다.', icon: Icons.error)).content;
  }
}