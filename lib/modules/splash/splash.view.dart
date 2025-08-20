import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pdfstand/core/extensions/context_extension.dart';
import 'package:pdfstand/core/extensions/widget_extension.dart';
import 'package:pdfstand/core/storage/storage_manager.dart';
import 'package:pdfstand/modules/base/base.view.dart';
import 'package:pdfstand/modules/splash/splash.provider.dart';
import 'package:pdfstand/modules/splash/splash.state.dart';
import 'package:pdfstand/product/service/toast.service.dart';
import 'package:pdfstand/product/theme/app_theme.dart';
import 'package:solar_icons/solar_icons.dart';

/// Created by Balaji Malathi on 8/19/2025 at 11:52.

class SplashView extends StatelessWidget {
  final String title;

  const SplashView({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return BaseView<LoginController, UserState>(
      provider: loginControllerProvider,
      onLoad: (vm, ref) {
        debugPrint("LoginController initialized");
      },
      builder: (context, state, vm, ref) {
        return Scaffold(
          appBar: AppBar(title: Text(title)),
          body: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              state.isLoading
                  ? const CircularProgressIndicator()
                  : state.email != null
                  ? Text("Welcome, ${state.email}")
                  : LoginForm(
                      state: state,
                      vm: vm,
                      onIconTap: () {
                        ref.read(appThemeProvider.notifier).toggleTheme();
                      },
                    ),
              TextFormField(
                onChanged: (s) {
                  vm.update(s);
                },
              ),
              Text(state.value ?? '-'),
              Text(
                'Get Smarter Everyday',
                style: context.textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w900,
                ),
              ),
              Text(
                'Start your journey towards book reading and gaining experience',
                style: context.textTheme.labelLarge?.copyWith(
                  fontWeight: FontWeight.w500,
                  color: context.colors.outline,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class LoginForm extends ConsumerStatefulWidget {
  final UserState state;
  final LoginController vm;
  final VoidCallback onIconTap;

  const LoginForm({
    super.key,
    required this.state,
    required this.vm,
    required this.onIconTap,
  });

  @override
  ConsumerState<LoginForm> createState() => _LoginFormState();
}

class _LoginFormState extends ConsumerState<LoginForm> {
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        TextField(
          controller: widget.vm.emailController,
          decoration: const InputDecoration(labelText: "Email"),
        ),
        TextField(
          controller: widget.vm.passController,
          decoration: const InputDecoration(labelText: "Password"),
          obscureText: true,
        ),
        Row(
          children: [
            ElevatedButton(
              onPressed: () {
                widget.vm.login(
                  widget.vm.emailController.text,
                  widget.vm.passController.text,
                );
              },
              child: const Text("Login"),
            ),
            IconButton(
              onPressed: widget.onIconTap,
              icon: Icon(SolarIconsOutline.home),
            ),
          ],
        ),

        IconButton(
          onPressed: () async {
            var data = await StorageManager.instance.get<bool>("loggedin");
            print(data);
          },
          icon: Icon(SolarIconsOutline.home),
        ),
        IconButton(
          onPressed: () async {
            context.toast.error(title: "Hey boi");
          },
          icon: Icon(SolarIconsOutline.bell),
        ),
      ].divide(SizedBox(height: 8)),
    );
  }
}
