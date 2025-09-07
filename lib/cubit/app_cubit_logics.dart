import 'package:flutter/material.dart';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:kafaaid_data/application/navigationBar.dart';
import 'package:kafaaid_data/application/screens/authentication/loginScreen.dart';
import 'package:kafaaid_data/application/screens/homeScreen.dart';
import 'package:kafaaid_data/application/screens/splash_screen.dart';
import 'package:kafaaid_data/cubit/shirkadaahaState.dart';
import 'package:kafaaid_data/cubit/shirkadahaCubits.dart';
import 'package:kafaaid_data/application/screens/detailScreen.dart';

class App_cubit_logics extends StatefulWidget {
  const App_cubit_logics({super.key});

  @override
  State<App_cubit_logics> createState() => _App_cubit_logicsState();
}

class _App_cubit_logicsState extends State<App_cubit_logics> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocBuilder<ShirkadahaCubits, ShirkadahaStates>(
          builder: (context, state) {
        if (state is DetailState) {
          return DetailScreen();
        }
        if (state is LoadedState) {
          return HomeScreen();
        }
        if (state is LoginState || state is RefreshingState) {
          return Splash_screen();
        }
        if (state is LoadingState) {
          return Splash_screen();
        } else {
          return Container();
        }
      }),
    );
  }
}
