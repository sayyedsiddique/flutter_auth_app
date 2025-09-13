  import 'package:flutter/material.dart';
  import 'package:flutter_auth_app/features/auth/presentation/components/my_button.dart';
  import 'package:flutter_auth_app/features/auth/presentation/components/my_textfield.dart';
  import 'package:flutter_auth_app/features/auth/presentation/cubits/auth_cubit.dart';
  import 'package:flutter_bloc/flutter_bloc.dart';

  class RegisterPage extends StatefulWidget {
    final void Function()? togglePages;

    const RegisterPage({super.key, this.togglePages});

    @override
    State<RegisterPage> createState() => _RegisterPageState();
  }

  class _RegisterPageState extends State<RegisterPage> {
    final nameController = TextEditingController();
    final emailController = TextEditingController();
    final pwController = TextEditingController();
    final confirmPwController = TextEditingController();

    // register button pressed
    void register() {
      // prepare info
      final String name = nameController.text;
      final String email = emailController.text;
      final String pw = pwController.text;
      final String confirmPw = confirmPwController.text;

      // auth cubit
      final authCubit = context.read<AuthCubit>();

      // ensure fields aren't empty
      if (name.isNotEmpty &&
          email.isNotEmpty &&
          pw.isNotEmpty &&
          confirmPw.isNotEmpty) {
            print("ensure fields aren't empty");
        // ensure pw match
        if (pw == confirmPw) {
          print("ensure pw match");
          authCubit.register(name, email, pw);
        }
        // pw doesn't match
        else {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(const SnackBar(content: Text("Password do not match!")));
        } 
      }
      // fields are empty -> display error
      else {
        print("fields are empty -> display error");
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Please complete all fields!")),
        );
      }
    }

    @override
    void dispose() {
      nameController.dispose();
      emailController.dispose();
      pwController.dispose();
      confirmPwController.dispose();

      super.dispose();
    }

    @override
    Widget build(BuildContext context) {
      return Scaffold(
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 25.0),
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // logo
                Icon(
                  Icons.lock_open,
                  size: 72,
                  color: Theme.of(context).colorScheme.primary,
                ),
                SizedBox(height: 25),
                // name of app
                Text(
                  "Let's create an account for you",
                  style: TextStyle(
                    fontSize: 16,
                    color: Theme.of(context).colorScheme.primary,
                  ),
                ),
                SizedBox(height: 25),
                // username textfield
                MyTextfield(
                  controller: nameController,
                  hintText: "Name",
                  obscureText: false,
                ),
                SizedBox(height: 10),

                // email textfield
                MyTextfield(
                  controller: emailController,
                  hintText: "Email",
                  obscureText: false,
                ),
                SizedBox(height: 10),
                // pw textfield
                MyTextfield(
                  controller: pwController,
                  hintText: "Password",
                  obscureText: true,
                ),

                SizedBox(height: 10),
                // confirt pw textfield
                MyTextfield(
                  controller: confirmPwController,
                  hintText: "Confirm Password",
                  obscureText: true,
                ),

                SizedBox(height: 25),
                // register button
                MyButton(onTap: register, text: "SIGN UP"),
                // oath sign in later.. (google + apple)
                SizedBox(height: 25),
                // don't have an account? register now
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Already have an account?",
                      style: TextStyle(color: Theme.of(context).primaryColor),
                    ),
                    GestureDetector(
                      onTap: widget.togglePages,
                      child: Text(
                        " Login now",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Theme.of(context).primaryColor,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      );
    }
  }
