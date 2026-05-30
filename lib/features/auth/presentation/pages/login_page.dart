import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/auth_bloc.dart';
import '../bloc/auth_event.dart';
import '../bloc/auth_state.dart';
import '../widgets/shimmer_loading.dart';

class LoginPage extends StatelessWidget {

  LoginPage({super.key});

  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: Text("Login"),
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),
        child: BlocConsumer<AuthBloc, AuthState>(

          listener: (context, state) {

            if (state is AuthSuccess) {

              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(state.loginEntity.message),
                ),
              );
            }

            if (state is AuthError) {

              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(state.message),
                ),
              );
            }
          },

          builder: (context, state) {

            return Column(
              children: [

                TextField(
                  controller: emailController,
                  decoration: InputDecoration(
                    hintText: "Email",
                  ),
                ),

                SizedBox(height: 20),

                TextField(
                  controller: passwordController,
                  obscureText: true,
                  decoration: InputDecoration(
                    hintText: "Password",
                  ),
                ),

                SizedBox(height: 30),

                state is AuthLoading
                    ? ShimmerLoading()
                    : ElevatedButton(
                        onPressed: () {

                          context.read<AuthBloc>().add(
                                LoginEvent(
                                  email: emailController.text,
                                  password: passwordController.text,
                                ),
                              );
                        },
                        child: Text("Login"),
                      ),
              ],
            );
          },
        ),
      ),
    );
  }
}