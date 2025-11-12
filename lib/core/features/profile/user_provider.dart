import 'package:flutter/material.dart';

enum UserRole { student, mentor, staff, admin }

class UserProfile {
  final String name;
  final UserRole role;
  final String university;
  UserProfile({required this.name, required this.role, this.university = '서울대학교'});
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