import 'package:gamemory/pages/home_page.dart';
import 'package:gamemory/pages/register_page.dart';
import 'package:flutter/material.dart';
import 'package:gamemory/api/api.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  TextEditingController usernameController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  String? usernameError;
  String? passwordError;

  void reset() {
    setState(() {
      usernameError = null;
      passwordError = null;
    });
  }

  void login() async {
    reset();

    String username = usernameController.text;
    String password = passwordController.text;

    if (username.length < 5) {
      setState(() {
        usernameError = "Username must more than 5 characters !";
      });

      usernameError = "Username must more than 5 characters !";
      return;
    }

    if (password.length < 8) {
      setState(() {
        passwordError = "Password must more than equal 8 characters !";
      });

      passwordError = "Password must more than equal 8 characters !";
      return;
    } else if (!RegExp(
      r'^(?=.*[A-Za-z])(?=.*\d)[A-Za-z\d]+$',
    ).hasMatch(password)) {
      setState(() {
        passwordError = "Password must be alphanumeric!";
      });
      return;
    }

    var (success, err) = await loginHandler(username, password);

    if (success) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Login Success'),
          duration: Duration(seconds: 3),
        ),
      );

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => HomePage(username: username)),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Login Failed'),
          duration: Duration(seconds: 3), // Optional: set duration
        ),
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
            Image.asset('lib/assets/Logo.png', width: 100.0, height: 100.0),
            Text("Login Page", style: TextStyle(fontSize: 24.0)),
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
            SizedBox(
              width: double.infinity,
              child: TextButton(
                onPressed: () => {login()},
                child: Text("Sign In", style: TextStyle(color: Colors.white)),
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
                  Text("Don't have account ?"),
                  SizedBox(width: 4.0),
                  TextButton(
                    onPressed: () => {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (context) => RegisterPage()),
                      ),
                    },
                    child: Text(
                      "Register here",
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
