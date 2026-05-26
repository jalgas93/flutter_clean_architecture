import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_clean_architecture/feature/auth/presentation/bloc/auth/auth_bloc.dart';
import 'package:get_it/get_it.dart';

class BlocProviders {
  BlocProviders._();

  static List<BlocProvider> get providers => [
    // AUTH
    BlocProvider<AuthBloc>(create: (_) => GetIt.I<AuthBloc>()),

    // USER
    //BlocProvider<UserBloc>(create: (_) => GetIt.I<UserBloc>()),

    // EXAMPLE ADD MORE
    // BlocProvider<CartBloc>(
    //   create: (_) => GetIt.I<CartBloc>(),
    // ),
  ];
}
