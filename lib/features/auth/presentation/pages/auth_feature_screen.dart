import 'package:any_image_view/any_image_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:gap/gap.dart';
import 'package:glass_kit/glass_kit.dart';
import 'package:go_router/go_router.dart';
import 'package:sizer/sizer.dart';
import 'package:talabat_app/core/constants/app_colors.dart';
import 'package:talabat_app/core/navigation/routers.dart';
import 'package:talabat_app/core/widgets/bg_container.dart';
import 'package:talabat_app/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:talabat_app/features/auth/presentation/cubit/auth_state.dart';
import 'package:talabat_app/features/auth/presentation/widgets/auth_switch_widget.dart';
import 'package:talabat_app/features/auth/presentation/widgets/login_widget.dart';
import 'package:talabat_app/features/auth/presentation/widgets/signup_content_widget.dart';

class AuthFeatureScreen extends HookWidget {
  const AuthFeatureScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isLogin = useState(true);
    final cubit = context.read<AuthCubit>();

    final emailLoginController = useTextEditingController(
      text: 'amaal0088@gmail.com',
    );
    final passwordLoginController = useTextEditingController(
      text: 'Asdfg09123',
    );

    final emailController = useTextEditingController();
    final passwordController = useTextEditingController();
    final nameController = useTextEditingController();
    final formKey = useMemoized(() => GlobalKey<FormState>());

    return Scaffold(
      body: BgContainer(
        child: BlocConsumer<AuthCubit, AuthState>(
          listener: (context, state) {
            if (state is AuthSuccessState) {
              context.go(Routes.home);
            }
            if (state is AuthErrorState) {
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(SnackBar(content: Text(state.message)));
            }
          },
          builder: (context, state) {
            final isLoading = state is AuthLoadingState;
            return Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(vertical: 40),
                child: Column(
                  children: [
                    AnyImageView(
                      imagePath: 'assets/images/logo_t.png',
                      height: 110,
                    ),

                    const Gap(20),

                    Form(
                      key: formKey,
                      child: AnimatedSize(
                        duration: const Duration(milliseconds: 300),
                        curve: Curves.easeInOut,
                        child: SizedBox(
                          width: 85.sw,
                          child: GlassContainer.frostedGlass(
                            width: 85.sw,
                            height: isLogin.value ? 48.h : 55.h,
                            padding: const EdgeInsets.all(20),
                            borderRadius: BorderRadius.circular(24),
                            blur: 15,
                            borderColor: AppColors.textPrimary.withValues(
                              alpha: 0.2,
                            ),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                AuthSwitchWidget(
                                  isLogin: isLogin.value,
                                  onLoginTap: () => isLogin.value = true,
                                  onSignUpTap: () => isLogin.value = false,
                                ),
                                const Gap(20),
                                Text(
                                  isLogin.value
                                      ? 'Welcome Back'
                                      : 'Create Account',
                                  style: TextStyle(
                                    color: AppColors.textPrimary,
                                    fontSize: 24,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const Gap(10),
                                Text(
                                  isLogin.value
                                      ? 'Log in to continue'
                                      : 'Sign up to create your account',
                                  style: const TextStyle(color: Colors.black),
                                ),
                                const Gap(25),
                                if (isLogin.value)
                                  LoginContentWidget(
                                    emailController: emailLoginController,
                                    passwordController: passwordLoginController,
                                    isLoading: isLoading,
                                    onTap: () {
                                      if (formKey.currentState!.validate()) {
                                        cubit.login(
                                          email: emailLoginController.text
                                              .trim(),
                                          password: passwordLoginController.text
                                              .trim(),
                                        );
                                      }
                                    },
                                  )
                                else
                                  SignUpContentWidget(
                                    nameController: nameController,
                                    emailController: emailController,
                                    passwordController: passwordController,
                                    isLoading: isLoading,
                                    onTap: () {
                                      if (formKey.currentState!.validate()) {
                                        cubit.signUp(
                                          name: nameController.text.trim(),
                                          email: emailController.text.trim(),
                                          password: passwordController.text
                                              .trim(),
                                        );
                                      }
                                    },
                                  ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
