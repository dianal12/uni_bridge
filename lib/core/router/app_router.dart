import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:uni_bridge/core/features/checklist/checklist_screen.dart';
import 'package:uni_bridge/core/features/community/community_screen.dart';
import 'package:uni_bridge/core/features/resources/resource_screen.dart';
import 'package:uni_bridge/core/features/profile/profile_screen.dart';

final GoRouter appRouter = GoRouter(
  routes: [
    GoRoute(path: '/', builder: (_, __) => const ChecklistScreen()),
    GoRoute(path: '/community', builder: (_, __) => const CommunityScreen()),
    GoRoute(path: '/resources', builder: (_, __) => const ResourceScreen()),
    GoRoute(path: '/profile', builder: (_, __) => const ProfileScreen()),
  ],
);
