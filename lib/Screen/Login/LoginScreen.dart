import 'package:flutter/material.dart';

import '../../Widgets/Components/BaseScreen.dart';
import 'LoginView.dart';
import '../../Widgets/Components/ScreenState.dart';
import 'LoginState.dart';

class LoginScreen extends StatefulWidget {
  /// The setup step Back returns to on a TV; null outside the setup.
  final int? setupPage;

  const LoginScreen({super.key, this.setupPage});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends BaseScreen<LoginScreen>
    with ScreenStateHost<LoginScreen, LoginState> {
  @override
  LoginState buildState() => LoginState();

  @override
  Widget buildContent(BuildContext context) {
    final view = LoginView(onDone: state.enter);
    final setupPage = widget.setupPage;
    if (setupPage == null) return view;
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) =>
          didPop ? null : state.backToSetup(setupPage),
      child: view,
    );
  }
}
