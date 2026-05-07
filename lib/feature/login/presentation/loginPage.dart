import 'package:emcommercelite/core/customtextfield/inputCustomButton.dart';
import 'package:emcommercelite/core/customtextfield/vaildator.dart';
import 'package:emcommercelite/feature/home/presentation/View/homePage.dart';
import 'package:emcommercelite/feature/login/data/viewModel/cubit/login_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class Loginpage extends StatefulWidget {
  const Loginpage({super.key});

  @override
  State<Loginpage> createState() => _LoginpageState();
}

class _LoginpageState extends State<Loginpage> {
  TextEditingController controllername = TextEditingController();

  TextEditingController controllerpassword = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: BlocProvider(
          create: (context) => LoginCubit(),
          child: Center(
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CircleAvatar(
                      radius: 60,
                      backgroundImage: AssetImage(
                        "assets/images/22e21dae-cd46-4a07-9144-7be4523e9438.jpg",
                      ),
                    ),

                    const SizedBox(height: 20),

                    Inputcustombutton(
                      labelText: "name",
                      controller: controllername,
                      prefixIcon: Icons.person,
                      hint: "Enter your name",
                      keyboardType: TextInputType.name,
                      validator: MyValidators.displayNamevalidator,
                    ),

                    const SizedBox(height: 15),

                    Inputcustombutton(
                      labelText: "Password",
                      controller: controllerpassword,
                      prefixIcon: Icons.lock,
                      hint: "Enter your password",
                      validator: MyValidators.passwordValidator,
                      keyboardType: TextInputType.visiblePassword,
                      obscureText: true,
                    ),
                    SizedBox(height: 2),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "Don't have account?",
                          style: TextStyle(color: Colors.blueGrey),
                        ),

                        TextButton(
                          onPressed: () {},

                          child: Text(
                            "Sign Up",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Colors.indigo,
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 9),
                    BlocConsumer<LoginCubit, LoginState>(
                      listener: (context, state) {
                        if (state is Loginfaluire) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              backgroundColor: Colors.red,
                              content: Text(
                                "Login failed, try again",
                                style: TextStyle(color: Colors.white),
                              ),
                            ),
                          );
                        }

                      else  if (state is LoginSuccess) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              backgroundColor: Colors.green,
                              content: Text(
                                "Login success",
                                style: TextStyle(color: Colors.white),
                              ),
                            ),
                          );

                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(builder: (context) => Homepage()),
                          );
                        }
                      },

                      builder: (context, state) {
                        final cubit = BlocProvider.of<LoginCubit>(context);

                        return SizedBox(
                          width: double.infinity,
                          height: 55,
                          child: ElevatedButton(
                            onPressed: () {
                              cubit.login(
                                controllername.text,
                                controllerpassword.text,
                              );
                            },

                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.indigo,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(14),
                              ),
                            ),

                            child: state is Loginloading
                                ? SizedBox(
                                    height: 20,
                                    width: 20,
                                    child: CircularProgressIndicator(
                                      color: Colors.white,
                                      strokeWidth: 2,
                                    ),
                                  )
                                : Text(
                                    "Login",
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 18,
                                    ),
                                  ),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
