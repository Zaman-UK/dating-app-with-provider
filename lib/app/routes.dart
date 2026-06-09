import 'package:dating_app/views/chat_history_view.dart';
import 'package:dating_app/views/live_view.dart';
import 'package:dating_app/views/lobby_view.dart';
import 'package:dating_app/views/match_view.dart';
import 'package:dating_app/views/my_like_view.dart';
import 'package:dating_app/views/profile_registration_view.dart';
import 'package:dating_app/views/profile_view.dart';
import 'package:flutter/material.dart';
import '../views/home_view.dart';
import '../views/login_view.dart';
import '../views/signup_view.dart';
import '../views/splash_view.dart';

class AppRoutes {
  // Route names
  static const splash = '/';
  static const login = '/login';
  static const signup = '/signup';
  static const home = '/home';
  static const profileRegisterView = '/profileRegisterView';
  static const profileView = '/profileView';
  static const lobbyView = '/lobbyView';
  static const chat = '/chatHistoryView';
  static const liveView = '/liveView';
  static const matchView = '/matchView';
  static const myLike = '/myLike';

  // Route map
  static final Map<String, WidgetBuilder> routes = {
    splash: (_) => const SplashView(),
    login: (_) => const LoginView(),
    signup: (_) => const SignUpView(),
    home: (_) => const HomeView(),
    profileRegisterView: (_) => const ProfileRegisterView(),
    profileView: (_) => const ProfileView(),
    lobbyView: (_) => const LobbyView(),
    chat: (_) => const ChatHistoryView(),
    liveView: (_) => const LiveView(),
    matchView: (_) => const MatchView(),
    myLike: (_) => const MyLikesView(),
  };
}
