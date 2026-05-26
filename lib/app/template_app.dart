import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_clean_architecture/app/app_environment.dart';
import 'package:flutter_clean_architecture/app/app_theme_provider_widget.dart';
import 'package:flutter_clean_architecture/app/router/app_router.dart';
import 'package:flutter_clean_architecture/app/router/observer/router_logging_observer.dart';
import 'package:flutter_clean_architecture/app/theme/app_theme.dart';
import 'package:flutter_clean_architecture/app/theme/bloc/app_theme_bloc.dart';
import 'package:flutter_clean_architecture/arch/lifecycle%20/lifecycle_watcher_state.dart';
import 'package:flutter_clean_architecture/core/bloc/bloc_providers.dart';
import 'package:flutter_clean_architecture/generated/l10n.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:get_it/get_it.dart';

class TemplateApp extends StatefulWidget {
  final AppEnvironment appEnvironment;

  const TemplateApp({required this.appEnvironment, super.key});

  @override
  State<TemplateApp> createState() => _TemplateAppState();
}

class _TemplateAppState extends LifecycleWatcherState<TemplateApp> {
  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [BlocProvider<AppThemeBloc>(create: (_) => GetIt.I.get())],
      child: _AppView(appEnvironment: widget.appEnvironment),
    );
  }
}

class _AppView extends StatelessWidget {
  final AppEnvironment appEnvironment;

  const _AppView({required this.appEnvironment});

  @override
  Widget build(BuildContext context) {
    final appTheme = context.watch<AppThemeBloc>().state;

    final appRouter = GetIt.I.get<AppRouter>();

    return AppThemeProvider(
      theme: appTheme,
      child: MultiBlocProvider(
        providers: BlocProviders.providers,
        child: MaterialApp.router(
          theme: ThemeTemplate().themeData(appTheme: appTheme),

          routerConfig: appRouter.config(
            navigatorObservers: () => [GetIt.I.get<RouterLoggingObserver>()],
          ),

          localizationsDelegates: const [
            S.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
            DefaultCupertinoLocalizations.delegate,
          ],
          supportedLocales: const [Locale('en')],
          locale: const Locale('ru'),

          debugShowCheckedModeBanner:
              appEnvironment.debugOptions.debugShowCheckedModeBanner,

          showPerformanceOverlay:
              appEnvironment.debugOptions.showPerformanceOverlay,

          debugShowMaterialGrid:
              appEnvironment.debugOptions.debugShowMaterialGrid,

          checkerboardRasterCacheImages:
              appEnvironment.debugOptions.checkerboardRasterCacheImages,

          checkerboardOffscreenLayers:
              appEnvironment.debugOptions.checkerboardOffscreenLayers,

          showSemanticsDebugger:
              appEnvironment.debugOptions.showSemanticsDebugger,
        ),
      ),
    );
  }
}
