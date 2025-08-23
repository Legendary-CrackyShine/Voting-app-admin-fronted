import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:voting_admin/providers/UserProvider.dart';
import 'package:voting_admin/utils/Component.dart';
import 'package:voting_admin/utils/Consts.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _codeFocusNode = FocusNode();
  var _formKey = GlobalKey<FormState>();
  var _emailController = TextEditingController();
  var _codeController = TextEditingController();

  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    _codeFocusNode.dispose();
    _emailController.dispose();
    _codeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    Userprovider userprovider = Provider.of<Userprovider>(context);

    return Scaffold(
      body: Row(
        children: [
          Expanded(
            child: Image.asset(
              "assets/images/loginbg.png",
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return const Center(child: Text("Image not found"));
              },
            ),
          ),

          SizedBox(width: 40),
          Expanded(
            child: Center(
              child: Card(
                elevation: 8,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                margin: const EdgeInsets.all(32),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 40,
                    vertical: 50,
                  ),
                  child: SizedBox(
                    width: 400,
                    height: 400, // limit form width
                    child: Column(
                      children: [
                        SizedBox(height: 20),
                        Text(
                          "Login",
                          style: TextStyle(
                            color: NORMAL_COLOR,
                            fontFamily: "Title",
                            fontSize: 45.0,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 30),
                        Form(
                          key: _formKey,
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 20),
                            child: Column(
                              children: [
                                TextFormField(
                                  controller: _emailController,
                                  keyboardType: TextInputType.emailAddress,
                                  onChanged: (value) {
                                    userprovider.changeSubmitted(false);
                                    userprovider.changeEmail(value);
                                  },
                                  autovalidateMode: userprovider.isSubmitted
                                      ? AutovalidateMode.onUserInteraction
                                      : AutovalidateMode.disabled,
                                  validator: (value) {
                                    if (value == null || value.isEmpty) {
                                      return 'Please enter an email';
                                    }
                                    if (!RegExp(
                                      r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$',
                                    ).hasMatch(value)) {
                                      return 'Enter a valid email';
                                    }
                                    return null; // valid
                                  },
                                  decoration: InputDecoration(
                                    prefixIcon: Icon(Icons.email),
                                    label: Text("Email"),
                                    labelStyle: TextStyle(
                                      color: NORMAL_COLOR,
                                      fontSize: 18.0,
                                    ),
                                    enabledBorder: _getBorder(),
                                    focusedBorder: _getFocusBorder(),
                                    errorBorder: _getErrBorder(),
                                    focusedErrorBorder: _getFocusErrFBorder(),
                                  ),
                                ),
                                SizedBox(height: 20),
                                Row(
                                  children: [
                                    Expanded(
                                      child: TextFormField(
                                        controller: _codeController,
                                        maxLength: 6,
                                        keyboardType: TextInputType.number,
                                        focusNode: _codeFocusNode,
                                        onChanged: (value) =>
                                            userprovider.changeCode(value),
                                        inputFormatters: [
                                          FilteringTextInputFormatter
                                              .digitsOnly,
                                        ],
                                        decoration: InputDecoration(
                                          prefixIcon: Icon(Icons.verified_user),
                                          suffixIcon: Container(
                                            decoration: BoxDecoration(
                                              border: Border(
                                                left: BorderSide(
                                                  width: 1,
                                                  color: Colors.grey,
                                                ),
                                              ),
                                            ),
                                            // count down timer show here by replacing with InkWll widget
                                            child: userprovider.countdown > 0
                                                ? Padding(
                                                    padding:
                                                        const EdgeInsets.only(
                                                          top: 7,
                                                        ),
                                                    child: Text(
                                                      "${userprovider.countdown}s",
                                                      style: TextStyle(
                                                        color: Colors.grey,
                                                        fontWeight:
                                                            FontWeight.bold,
                                                      ),
                                                    ),
                                                  )
                                                : InkWell(
                                                    onTap: () async {
                                                      userprovider
                                                          .changeSubmitted(
                                                            true,
                                                          );
                                                      bool success =
                                                          await userprovider
                                                              .getOtp();
                                                      if (success) {
                                                        userprovider
                                                            .startCountdown(
                                                              180,
                                                            );
                                                        FocusScope.of(
                                                          context,
                                                        ).requestFocus(
                                                          _codeFocusNode,
                                                        );
                                                      } else {
                                                        Component.errorToast(
                                                          context,
                                                          "OTP getting error. Please contact to service!",
                                                        );
                                                      }
                                                    },
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                          10,
                                                        ),
                                                    child: Image.asset(
                                                      "assets/images/get.png",
                                                      width: 10,
                                                      height: 10,
                                                    ),
                                                  ),
                                          ),
                                          labelText: "Verification Code",
                                          errorText: userprovider.codeErr,
                                          labelStyle: TextStyle(
                                            color: NORMAL_COLOR,
                                            fontSize: 18.0,
                                          ),
                                          enabledBorder: _getBorder(),
                                          focusedBorder: _getFocusBorder(),
                                          errorBorder: _getBorder(),
                                          focusedErrorBorder: _getFocusBorder(),
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 10),
                                  ],
                                ),
                                SizedBox(height: 50),
                                userprovider.isLoading
                                    ? Component.showLoading()
                                    : ElevatedButton(
                                        style: ElevatedButton.styleFrom(
                                          backgroundColor:
                                              userprovider.isLoginEnable
                                              ? const Color(0xff4dffb8)
                                              : Colors.white70,
                                          disabledBackgroundColor: Colors.grey,
                                          padding: const EdgeInsets.symmetric(
                                            vertical: 12,
                                            horizontal: 40,
                                          ),
                                          shape: RoundedRectangleBorder(
                                            borderRadius: BorderRadius.circular(
                                              10,
                                            ),
                                          ),
                                        ),
                                        onPressed: () async {
                                          if (!userprovider.isLoginEnable) {
                                            userprovider.setCodeErr(
                                              "Verification code must be 6 digits",
                                            );
                                          } else {
                                            //login
                                            bool success = await userprovider
                                                .login();
                                            if (success) {
                                              Component.successToast(
                                                context,
                                                "Login success",
                                              );
                                              context.go('/home');
                                            } else {
                                              Component.errorToast(
                                                context,
                                                "Login fail!",
                                              );
                                            }
                                          }
                                        },
                                        child: Text(
                                          "Login",
                                          style: TextStyle(
                                            fontSize: 18,
                                            fontWeight: FontWeight.bold,
                                            fontFamily: "ABeeZee",
                                          ),
                                        ),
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
            ),
          ),
        ],
      ),
    );
  }

  _getBorder() {
    return OutlineInputBorder(
      borderSide: BorderSide(color: NORMAL_COLOR, width: 0.5),
      borderRadius: BorderRadius.all(Radius.circular(10)),
    );
  }

  _getFocusBorder() {
    return OutlineInputBorder(
      borderSide: BorderSide(color: Colors.blue, width: 1),
      borderRadius: BorderRadius.all(Radius.circular(10)),
    );
  }

  _getErrBorder() {
    return OutlineInputBorder(
      borderSide: BorderSide(color: Colors.red, width: 0.5),
      borderRadius: BorderRadius.all(Radius.circular(10)),
    );
  }

  _getFocusErrFBorder() {
    return OutlineInputBorder(
      borderSide: BorderSide(color: Colors.red, width: 1),
      borderRadius: BorderRadius.all(Radius.circular(10)),
    );
  }
}
