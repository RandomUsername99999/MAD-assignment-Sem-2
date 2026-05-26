import 'package:flutter/material.dart';
import 'package:useful_app/components/shapes/hexagon.dart';
import 'package:useful_app/components/shapes/input_label.dart';
import 'package:useful_app/themes/gradient_theme_extension.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: Theme.of(context).extension<AppGradientTheme>()!.bgGradient,
        ),

        child: Center(
          child: Stack(
            alignment: Alignment.center,
            children: [
              OuterCard(),
              InnerCard(),
              IgnorePointer(ignoring: true, child: Heading()),
              IgnorePointer(child: Buttons()),
              //This needs to be changed so that it can be clickable later,
              //Do this by adding sized boxes/position widgets
              //OR put the buttons and text fields on the same widget
            ],
          ),
        ),
      ),
    );
  }
}

class Buttons extends StatefulWidget {
  const Buttons({super.key});

  @override
  State<Buttons> createState() => _ButtonsState();
}

class _ButtonsState extends State<Buttons> {
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.all(Radius.circular(10)),
        // color: Colors.transparent,
        color: Colors.transparent,
      ),
      width: 350,
      height: 600,
      alignment: Alignment.bottomCenter,
      //Login Button
      child: ClipPath(
        clipper: Hexagon(),
        child: Container(
          color: theme.colorScheme.secondary,
          width: 125,
          height: 125,
          alignment: Alignment.center,
          child: ClipPath(
            clipper: Hexagon(), // Use your custom clipper
            child: Container(
              color: theme.colorScheme.primary,
              width: 120,
              height: 120,
              child: Center(
                child: ClipPath(
                  clipper: Hexagon(),
                  child: Container(
                    height: 105,
                    width: 105,
                    color: theme.colorScheme.secondary,
                    child: Center(
                      child: ClipPath(
                        clipper: Hexagon(),
                        child: InkWell(
                          onTap: () {},
                          child: Container(
                            width: 100,
                            height: 100,
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                begin: Alignment.topCenter,
                                end: Alignment.bottomCenter,
                                colors: [
                                  Colors.green,
                                  const Color.fromARGB(255, 1, 72, 5),
                                ],
                              ),
                            ),
                            child: Center(
                              child: Text(
                                "Login",
                                style: TextStyle(fontSize: 30),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ), // The original rectangular widget
            ),
          ),
        ),
      ),
    );
  }
}

class Heading extends StatelessWidget {
  const Heading({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.all(Radius.circular(10)),
        color: Colors.transparent,
      ),
      width: 350,
      height: 500,
      alignment: Alignment.topCenter,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.all(Radius.circular(10)),
          border: Border.all(color: theme.colorScheme.secondary, width: 4),
          color: theme.colorScheme.primary,
        ),
        width: 200,
        height: 80,
        alignment: Alignment.center,
        child: Text("Login Page", style: TextStyle(fontSize: 30)),
      ),
    );
  }
}

class InnerCard extends StatefulWidget {
  const InnerCard({super.key});

  @override
  State<InnerCard> createState() => _InnerCardState();
}

class _InnerCardState extends State<InnerCard> {
  bool isObscured = true;
  IconData passwordSuffixIcon = Icons.visibility;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final gradientTheme = theme.extension<AppGradientTheme>()!;
    return Card(
      shape: RoundedRectangleBorder(
        side: BorderSide(color: theme.colorScheme.secondary, width: 2.0),
        borderRadius: BorderRadius.circular(10.0),
      ),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          gradient: gradientTheme.cardGradient,
        ),
        child: SizedBox(
          height: 450,
          width: 290,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  ClipPath(
                    clipper: InputLabel(),
                    child: Container(
                      color: theme.colorScheme.primary,
                      width: 200,
                      height: 20,
                      child: Padding(
                        padding: const EdgeInsets.only(left: 8.0),
                        child: Text("Username", style: TextStyle(fontSize: 15)),
                      ),
                    ),
                  ),
                  Container(
                    color: theme.colorScheme.primary,
                    child: Icon(
                      Icons.account_box_outlined,
                      size: 25,
                      color: theme.colorScheme.secondary,
                    ),
                  ),
                ],
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(14, 0, 14, 8),
                child: TextField(
                  cursorColor: theme.colorScheme.primary,
                  decoration: InputDecoration(
                    enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide(
                        color: theme.colorScheme.secondary,
                        width: 1.5,
                      ),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(
                        color: theme.colorScheme.secondary,
                        width: 2.0,
                      ),
                    ),
                    hintText: 'Username',
                  ),
                ),
              ),
              SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  ClipPath(
                    clipper: InputLabel(),
                    child: Container(
                      color: theme.colorScheme.primary,
                      width: 200,
                      height: 20,
                      child: Padding(
                        padding: const EdgeInsets.only(left: 8.0),
                        child: Text("Password", style: TextStyle(fontSize: 15)),
                      ),
                    ),
                  ),
                  Container(
                    color: theme.colorScheme.primary,
                    child: Icon(
                      Icons.lock,
                      size: 25,
                      color: theme.colorScheme.secondary,
                    ),
                  ),
                ],
              ),
              Padding(
                padding: EdgeInsets.fromLTRB(14, 0, 14, 8),
                child: TextFormField(
                  obscureText: isObscured,
                  obscuringCharacter: "#",
                  cursorColor: theme.colorScheme.primary,
                  decoration: InputDecoration(
                    enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide(
                        color: theme.colorScheme.secondary,
                        width: 1.5,
                      ),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(
                        color: theme.colorScheme.secondary,
                        width: 2.0,
                      ),
                    ),
                    hintText: 'Password',
                    suffixIcon: IconButton(
                      onPressed: () async {
                        setState(() {
                          isObscured = !isObscured;
                          passwordSuffixIcon =
                              passwordSuffixIcon == Icons.visibility
                              ? Icons.visibility_off
                              : Icons.visibility;
                        });
                      },
                      icon: Icon(
                        passwordSuffixIcon,
                        color: theme.colorScheme.secondary,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class OuterCard extends StatelessWidget {
  const OuterCard({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 550,
      width: 350,

      child: Card(
        color: Theme.of(context).colorScheme.primary,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10.0),
        ),
      ),
    );
  }
}
