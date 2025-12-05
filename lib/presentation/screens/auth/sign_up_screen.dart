import 'package:flutter/material.dart';
import 'package:flutter_faysal_game/core/constants/app_colors.dart';
import 'package:flutter_faysal_game/core/constants/input_field_decorations.dart';
import 'package:flutter_faysal_game/core/utils/helpers.dart';
import 'package:flutter_faysal_game/presentation/screens/auth/log_in_warpaer.dart';
import 'package:flutter_faysal_game/presentation/screens/auth/sign_in_screen.dart';
import 'package:flutter_faysal_game/widgets/app_button.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final List<FocusNode> fNodes = [FocusNode(), FocusNode(), FocusNode()];
  final GlobalKey<FormBuilderState> _formKey = GlobalKey<FormBuilderState>();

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
                /// Logo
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

                /// Form
                Expanded(
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 20.w),
                    child: Column(
                      children: [
                        SizedBox(height: 33.h),

                        /// Name
                        FormBuilderTextField(
                          focusNode: fNodes[0],
                          name: 'name',
                          decoration: AppInputDecor.loginPageInputDecor.copyWith(
                            hintText: "Full Name",
                          ),
                          keyboardType: TextInputType.name,
                        ),

                        SizedBox(height: 20.h),

                        /// Email or Phone
                        FormBuilderTextField(
                          focusNode: fNodes[1],
                          name: 'email',
                          decoration: AppInputDecor.loginPageInputDecor.copyWith(
                            hintText: "Email or Phone",
                          ),
                          keyboardType: TextInputType.emailAddress,
                        ),

                        SizedBox(height: 20.h),

                        /// Password
                        FormBuilderTextField(
                          focusNode: fNodes[2],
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

                        SizedBox(height: 40.h),

                        /// Sign Up Button
                        SizedBox(
                          height: 50.h,
                          child: AppTextButton(
                            buttonColor: AppColors.primary,
                            title: "Sign Up",
                            titleColor: AppColors.white,
                            onTap: () {},
                          ),
                        ),

                        SizedBox(height: 180.h),

                        /// Already have account?
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              "Already have an account? ",
                              style: TextStyle(
                                fontSize: 12.sp,
                                color: AppColors.black,
                              ),
                            ),
                            GestureDetector(
                              onTap: () => Helpers.push( LoginScreen()),
                              child: Text(
                                "Login",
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
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
