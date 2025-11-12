import 'package:flutter/material.dart';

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
  List<ChecklistTask> _tasks = [
    ChecklistTask(title: 'D-2 비자 신청 완료', category: '비자/서류', dueDate: DateTime.now().add(const Duration(days: 30)), resourceLink: 'https://visa.go.kr'),
    ChecklistTask(title: '기숙사 입주 등록 확인', category: '생활/숙소', dueDate: DateTime.now().add(const Duration(days: 15))),
    ChecklistTask(title: '은행 계좌 개설 (외국인 등록증 수령 후)', category: '재정', dueDate: DateTime.now().add(const Duration(days: 40))),
    ChecklistTask(title: '외국인 등록증(ARC) 신청', category: '비자/서류', dueDate: DateTime.now().add(const Duration(days: 90))),
    ChecklistTask(title: '휴대폰 유심칩 개통', category: '생활/통신'),
    ChecklistTask(title: '수강 신청 확인 및 시간표 등록', category: '학업', dueDate: DateTime.now().add(const Duration(days: 7))),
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