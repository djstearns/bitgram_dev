import 'package:bitgram/Configs/colors.dart';
import 'package:bitgram/Configs/layout.dart';
import 'package:bitgram/Services/auth_services.dart';
import 'package:bitgram/Src/Home/home_screen.dart';
import 'package:bitgram/Src/signup_screen.dart';
import 'package:bitgram/Utils/helper.dart';
import 'package:bitgram/Widgets/custom_button.dart';
import 'package:bitgram/Widgets/custom_text_form_field.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({Key key}) : super(key: key);

  @override
  _LoginScreenState createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  TextEditingController emailController = TextEditingController();
  TextEditingController passController = TextEditingController();
  bool isLoading = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ModalProgressHUD(
        inAsyncCall: isLoading,
        child: Form(
          key: _formKey,
          child: Container(
            margin: EdgeInsets.all(20),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                RichText(
                  text: TextSpan(
                      text: 'Bit',
                      style: headingTextStyle.copyWith(
                        color: Colors.black,
                      ),
                      children: [
                        TextSpan(
                            text: 'Gram',
                            style:
                                headingTextStyle.copyWith(color: primaryColor))
                      ]),
                ),
                SizedBox(
                  height: baseMargin * 3,
                ),
                CustomTextFormField(
                  hintText: "Enter your email",
                  labelText: "Email",
                  controller: emailController,
                  validator: (val) {
                    Pattern pattern =
                        r"^[a-zA-Z0-9.!#$%&'*+/=?^_`{|}~-]+@[a-zA-Z0-9](?:[a-zA-Z0-9-]"
                        r"{0,253}[a-zA-Z0-9])?(?:\.[a-zA-Z0-9](?:[a-zA-Z0-9-]"
                        r"{0,253}[a-zA-Z0-9])?)*$";
                    RegExp regex = new RegExp(pattern);
                    if (!regex.hasMatch(val) || val == null)
                      return 'Enter a valid email address';
                    else
                      return null;
                  },
                ),
                SizedBox(
                  height: baseMargin - 10,
                ),
                CustomTextFormField(
                  validator: (val) =>
                      val.isEmpty ? "This field is required" : null,
                  obscureText: true,
                  hintText: "Enter your password",
                  labelText: "Password",
                  controller: passController,
                ),
                SizedBox(
                  height: baseMargin * 2,
                ),
                CustomButton(
                  text: "Login",
                  onTap: () async {
                    if (_formKey.currentState.validate()) {
                      FocusScope.of(context).unfocus();
                      setState(() {
                        isLoading = true;
                      });
                      var result = await AuthServices.signIn(
                          email: emailController.text,
                          password: passController.text);
                      if (result == "Success") {
                        Helper.toReplacementScreen(context, HomeScreen());
                        Helper.showSnack(context, "Logged In Successfully");
                        setState(() {
                          isLoading = false;
                        });
                      } else {
                        Helper.showSnack(context, result);
                        setState(() {
                          isLoading = false;
                        });
                      }
                    } else {
                      Helper.showSnack(context, "Fill the Fields Correctly");
                    }
                  },
                ),
                SizedBox(
                  height: baseMargin,
                ),
                RichText(
                  text: TextSpan(
                      text: 'Don\'t have an account?',
                      style: headingTextStyle.copyWith(
                          color: Colors.black, fontSize: 14),
                      children: [
                        TextSpan(
                            recognizer: TapGestureRecognizer()
                              ..onTap = () =>
                                  Helper.toScreen(context, SignUpScreen()),
                            text: ' Sign Up',
                            style: headingTextStyle.copyWith(
                                decoration: TextDecoration.underline,
                                color: primaryColor,
                                fontSize: 14))
                      ]),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
