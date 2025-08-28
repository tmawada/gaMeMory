import 'package:gamemory/api/api.dart';
import 'package:gamemory/pages/login_page.dart';
import 'package:flutter/material.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  TextEditingController usernameController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController confirmPasswordController = TextEditingController();

  String? usernameError;
  String? passwordError;
  String? confirmPasswordError;

  void reset() {
    setState(() {
      usernameError = null;
      passwordError = null;
      confirmPasswordError = null;
    });
  }

  void login() async {
    reset();

    String username = usernameController.text;
    String password = passwordController.text;
    String confirmPassword = confirmPasswordController.text;

    if (username.length < 5) {
      setState(() {
        usernameError = "Username must more than 5 characters !";
      });

      return;
    }

    if (password.length < 8) {
      setState(() {
        passwordError = "Password must more than equal 8 characters !";
      });

      return;
    } else if (!RegExp(
      r'^(?=.*[A-Za-z])(?=.*\d)[A-Za-z\d]+$',
    ).hasMatch(password)) {
      setState(() {
        passwordError = "Password must be alphanumeric!";
      });

      return;
    }

    if (confirmPassword.isEmpty) {
      setState(() {
        confirmPasswordError = "Confirm Password can't be empty";
      });

      return;
    } else if (confirmPassword != password) {
      setState(() {
        confirmPasswordError = "Confirm Password Not Match";
      });

      return;
    }

    var (success, err) = await registerHandler(username, password);

    if (success) {
      showDialog(
        context: context,
        builder: (context) {
          return AlertDialog(
            title: Text("Success"),
            content: Text("Register Success"),
            actions: [
              TextButton(
                onPressed: () => {
                  Navigator.pop(context),
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (context) => LoginPage()),
                  ),
                },
                child: Text("OK"),
              ),
            ],
          );
        },
      );
    } else {
      showDialog(
        context: context,
        builder: (context) {
          return AlertDialog(
            title: Text("Failed"),
            content: Text("Register Failed: $err"),
            actions: [
              TextButton(
                onPressed: () => {Navigator.pop(context)},
                child: Text("OK"),
              ),
            ],
          );
        },
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Container(
        width: double.infinity,
        margin: EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text("Regitser", style: TextStyle(fontSize: 24.0)),
            SizedBox(height: 16.0),
            TextField(
              controller: usernameController,
              decoration: InputDecoration(
                hintText: "Username",
                labelText: "Username",
                border: OutlineInputBorder(),
                errorText: usernameError,
              ),
            ),
            SizedBox(height: 8.0),
            TextField(
              controller: passwordController,
              decoration: InputDecoration(
                hintText: "Password",
                labelText: "Password",
                border: OutlineInputBorder(),
                errorText: passwordError,
              ),
              obscureText: true,
            ),
            SizedBox(height: 8.0),
            TextField(
              controller: confirmPasswordController,
              decoration: InputDecoration(
                hintText: "Confirm Password",
                labelText: "Confirm Password",
                border: OutlineInputBorder(),
                errorText: confirmPasswordError,
              ),
              obscureText: true,
            ),
            SizedBox(height: 8.0),
            SizedBox(
              width: double.infinity,
              child: TextButton(
                onPressed: () => {login()},
                child: Text("Register", style: TextStyle(color: Colors.white)),
                style: ButtonStyle(
                  backgroundColor: MaterialStateProperty.all(
                    Theme.of(context).colorScheme.primary,
                  ),
                ),
              ),
            ),
            SizedBox(height: 8.0),
            SizedBox(
              width: double.infinity,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text("Already have an account ?"),
                  SizedBox(width: 4.0),
                  TextButton(
                    onPressed: () => {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (context) => LoginPage()),
                      ),
                    },
                    child: Text(
                      "Login here",
                      style: TextStyle(color: Colors.blue),
                    ),
                    style: ButtonStyle(
                      padding: MaterialStateProperty.all(EdgeInsets.zero),
                      backgroundColor: MaterialStateProperty.all(
                        Colors.transparent,
                      ),
                      overlayColor: MaterialStateProperty.all(
                        Colors.transparent,
                      ),
                      shadowColor: MaterialStateProperty.all(
                        Colors.transparent,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
