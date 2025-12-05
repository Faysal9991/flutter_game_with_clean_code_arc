import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:flutter_faysal_game/core/constants/app_colors.dart';
import 'package:flutter_faysal_game/core/constants/input_field_decorations.dart';
import 'package:flutter_faysal_game/core/utils/helpers.dart';
import 'package:flutter_faysal_game/presentation/providers/auth_provider.dart';
import 'package:flutter_faysal_game/presentation/screens/auth/log_in_warpaer.dart';
import 'package:flutter_faysal_game/presentation/screens/auth/sign_up_screen.dart';
import 'package:flutter_faysal_game/presentation/screens/home/home_screen.dart';
import 'package:flutter_faysal_game/widgets/app_button.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final List<FocusNode> fNodes = [FocusNode(), FocusNode()];
  final GlobalKey<FormBuilderState> _formKey = GlobalKey<FormBuilderState>();
  final TextEditingController textEditingController = TextEditingController();

  bool obsecureText = true;

  @override
  Widget build(BuildContext context) {
    return LoginScreenWrapper(
      child: SingleChildScrollView(
        child: FormBuilder(
          key: _formKey,
          child: SizedBox(
            height: 812.h,
            width: 375.w,
            child: Column(
              children: [
                /// Logo Section
                SizedBox(
                  height: 230.h,
                  width: 375.w,
                  child: Center(
                    child: Hero(
                      tag: 'logo',
                      child: Image.asset(
                        'assets/images/logo.png',
                        height: 100.h,
                        width: 195.w,
                      ),
                    ),
                  ),
                ),

                /// Form Section
                Expanded(
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 20.w),
                    child: Column(
                      children: [
                     SizedBox(height: 33.h),

                        /// Email / Phone
                        FormBuilderTextField(
                          controller: textEditingController,
                          focusNode: fNodes[0],
                          name: 'email',
                          decoration: AppInputDecor.loginPageInputDecor.copyWith(
                            hintText: "Email or Phone",
                          ),
                          keyboardType: TextInputType.emailAddress,
                        ),

                        SizedBox(height:   20.h),

                        /// Password
                        FormBuilderTextField(
                          focusNode: fNodes[1],
                          name: 'password',
                          obscureText: obsecureText,
                          decoration: AppInputDecor.loginPageInputDecor.copyWith(
                            hintText: "Password",
                            suffixIcon: GestureDetector(
                              onTap: () {
                                setState(() {
                                  obsecureText = !obsecureText;
                                });
                              },
                              child: Icon(
                                obsecureText
                                    ? Icons.visibility_off_outlined
                                    : Icons.visibility,
                                color: AppColors.black,
                              ),
                            ),
                          ),
                        ),

                       SizedBox(height: 20.h),

                        /// Forgot Password
                        SizedBox(
                          height: 18.h,
                          width: 335.w,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              Text(
                                "Forgot Password?",
                                style: TextStyle(
                                  fontSize: 12.sp,
                                  color: AppColors.black,
                                ),
                              ),
                            ],
                          ),
                        ),

                        SizedBox(height:40.h),

                        /// Login Button (UI only)
                      SizedBox(
  height: 50.h,
  child: Consumer<AuthProvider>(
    builder: (context, provider, child) {
      return AppTextButton(
        buttonColor: AppColors.primary,
        title: provider.isLoading ? "Loading..." : "Login",
        titleColor: AppColors.white,
       onTap: () async {
  if (_formKey.currentState!.saveAndValidate()) {
    final email = _formKey.currentState!.value['email'];
    final password = _formKey.currentState!.value['password'];

    // Show loading
    EasyLoading.show(status: 'Logging in...');

    final success = await provider.signIn(email, password);

    // Dismiss loading
    EasyLoading.dismiss();

    if (success) {
      Helpers.showSnack("Login Successful!");
      Helpers.push(const HomeScreen());
    } else {
      Helpers.showSnack(provider.errorMessage ?? "Login Failed!");
    }
  } else {
    Helpers.showSnack("Invalid form input!");
  }
}

      );
    },
  ),
                      ),

                    SizedBox(height:220.h),

                        /// Sign Up Link
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              "Don’t have an account? ",
                              style: TextStyle(
                                fontSize: 12.sp,
                                color: AppColors.black,
                              ),
                            ),
                            GestureDetector(
                              onTap: () => Helpers.push( SignUpScreen()),
                              child: Text(
                                "Sign Up",
                                style: TextStyle(
                                  fontSize: 12.sp,
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.primary,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
