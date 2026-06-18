import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'application/matches_notifier.dart';
import 'core/theme/app_theme.dart';
import 'data/repositories/match_repository.dart';
import 'presentation/home/home_screen.dart';

class CricketScoreApp extends StatelessWidget {
  const CricketScoreApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        Provider(create: (_) => MatchRepository()),
        ChangeNotifierProxyProvider<MatchRepository, MatchesNotifier>(
          create: (context) => MatchesNotifier(context.read<MatchRepository>()),
          update: (_, repository, notifier) => notifier ?? MatchesNotifier(repository),
        ),
      ],
      child: MaterialApp(
        title: 'Cricket Score',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light(),
        home: const HomeScreen(),
      ),
    );
  }
}