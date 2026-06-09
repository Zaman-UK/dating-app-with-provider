import 'package:appwrite/appwrite.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
// ViewModels
import 'core/api/account_api_manager.dart';

import 'data/network/appwrite_service.dart';
import 'view_models/auth_view_model.dart';
import 'view_models/avatar_view_model.dart';
import 'view_models/bottom_navigation_bar_view_model.dart';
import 'view_models/chat_history_view_model.dart';
import 'view_models/live_view_model.dart';
import 'view_models/lobby_view_model.dart';
import 'view_models/login_view_model.dart';
import 'view_models/match_view_model.dart';
import 'view_models/my_like_view_model.dart';
import 'view_models/profile_registration_view_model.dart';
import 'view_models/profile_view_model.dart';
import 'view_models/singup_view_model.dart';
// APIs

import 'core/api/chat_history_api_manager.dart';
import 'core/api/live_user_api_manager.dart';
import 'core/api/lobby_api_manager.dart';
import 'core/api/match_api_manager.dart';
import 'core/api/my_like_api_manager.dart';
import 'core/api/profile_api_manager.dart';
import 'data/network/network_api_service.dart';
import 'app/app.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  AppwriteService();

  // -------------------------------
  // API Managers
  // -------------------------------
  final networkService = NetworkApiService();
  final profileApiManager = ProfileApiManager(Client());
  final accountApiManager = AccountApiManager(networkService);
  // final avatarApiManager = AvatarApiManager(client: );
  final liveApiManager = LiveApiManager(networkService);
  final chatHistoryApiManager = ChatHistoryApiManager(networkService);
  final lobbyApiManager = LobbyApiManager(networkService);
  final matchApiManager = MatchApiManager(networkService);
  final myLikeApiManager = MyLikesApiManager(networkService);

  // -------------------------------
  // Run App with Providers
  // -------------------------------
  runApp(
    MultiProvider(
      providers: [
        // Auth
        ChangeNotifierProvider<AuthViewModel>(
          create: (_) => AuthViewModel(
            profileApiManager: profileApiManager,

            accountApiManager: accountApiManager,
          ),
        ),

        // Login & Signup
        ChangeNotifierProxyProvider<AuthViewModel, LoginViewModel>(
          create: (context) => LoginViewModel(context.read<AuthViewModel>()),
          update: (_, authVM, loginVM) => loginVM!..updateAuthVM(authVM),
        ),
        ChangeNotifierProvider(
          create: (context) => SignupViewModel(context.read<AuthViewModel>()),
        ),

        // Avatar
        // ChangeNotifierProvider<AvatarViewModel>(
        //   create: (_) => AvatarViewModel(avatarApiManager),
        // ),

        // Profile Registration
        ChangeNotifierProxyProvider2<
          AuthViewModel,
          AvatarViewModel,
          ProfileRegisterViewModel
        >(
          create: (context) => ProfileRegisterViewModel(
            profileApiManager: profileApiManager,
            authVM: context.read<AuthViewModel>(),
            avatarVM: context.read<AvatarViewModel>(),
          ),
          update: (_, authVM, avatarVM, registerVM) => registerVM!
            ..authVM = authVM
            ..avatarVM = avatarVM,
        ),

        // 3️⃣ ProfileViewModel
        ChangeNotifierProxyProvider2<
          AuthViewModel,
          AvatarViewModel,
          ProfileViewModel
        >(
          create: (context) => ProfileViewModel(
            api: profileApiManager,
            authVM: context
                .read<AuthViewModel>(), // inject existing AuthViewModel
            avatarVM: context
                .read<AvatarViewModel>(), // inject existing AvatarViewModel
          ),
          update: (context, authVM, avatarVM, profileVM) => profileVM!
            ..authVM = authVM
            ..avatarVM = avatarVM,
        ),
        // Lobby
        ChangeNotifierProxyProvider<AuthViewModel, LobbyViewModel>(
          create: (_) => LobbyViewModel(
            lobbyApi: lobbyApiManager, // your LobbyApiManager instance
            profileApi: profileApiManager, // your ProfileApiManager instance
            authVM: AuthViewModel(
              accountApiManager: accountApiManager,
              profileApiManager: profileApiManager,
            ),
          ),
          update: (_, authVM, lobbyVM) =>
              lobbyVM!..authVM = authVM, // inject the real authVM
        ),

        // Live
        ChangeNotifierProxyProvider<AuthViewModel, LiveViewModel>(
          create: (context) => LiveViewModel(
            liveApiManager, // your LiveApiManager instance
            context.read<AuthViewModel>(), // temporary AuthViewModel
          ),
          update: (_, authVM, liveVM) => liveVM!..authVM = authVM,
        ),

        // Chat History
        ChangeNotifierProvider(
          create: (context) => ChatHistoryViewModel(
            chatApi: chatHistoryApiManager,
            profileApi: profileApiManager,
            lobbyApi: lobbyApiManager,
          ),
        ),

        // Match
        ChangeNotifierProxyProvider<AuthViewModel, MatchViewModel>(
          create: (context) =>
              MatchViewModel(matchApiManager, context.read<AuthViewModel>()),
          update: (_, authVM, matchVM) => matchVM!..authVM = authVM,
        ),

        // My Likes
        ChangeNotifierProxyProvider<AuthViewModel, MyLikesViewModel>(
          create: (_) => MyLikesViewModel(myLikeApiManager), // only API here
          update: (_, authVM, likeVM) =>
              likeVM!..authVM = authVM, // assign AuthViewModel here
        ),

        // Bottom Navigation
        ChangeNotifierProvider(create: (_) => BottomNavProvider()),
      ],
      child: const MyApp(),
    ),
  );
}
