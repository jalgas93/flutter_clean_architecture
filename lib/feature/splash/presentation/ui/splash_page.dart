import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_clean_architecture/app/theme/bloc/app_theme.dart';
import 'package:flutter_clean_architecture/core/widgets/adaptive_circular_progress.dart';
import 'package:get_it/get_it.dart';


class SplashPage extends StatelessWidget {
  final VoidCallback? onLoad;

  const SplashPage({this.onLoad, super.key});

  @override
  Widget build(BuildContext context) {
    return Container();
    // return BlocProvider<SplashBloc>(
    //   create: (_) => GetIt.I.get()..add(const SplashEvent.init()),
    //   child: SrBlocBuilder<SplashBloc, SplashState, SplashSR>(
    //     onSR: _onSingleResult,
    //     builder: (_, state) => const _SplashPageContent(),
    //   ),
    // );
  }

  // void _onSingleResult(BuildContext context, SplashSR sr) {
  //   sr.when(loadFinished: () => onLoad?.call());
  // }
}

/// Пример виджета - контента сплэша
class _SplashPageContent extends StatelessWidget {
  const _SplashPageContent({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final appTheme = AppTheme.of(context);

    return Scaffold(
      body: SafeArea(
        child: Container(
          alignment: Alignment.center,
          color: appTheme.colorTheme.backgroundSurface,
          child: const AdaptiveCircularProgressWidget(),
        ),
      ),
    );
  }
}
