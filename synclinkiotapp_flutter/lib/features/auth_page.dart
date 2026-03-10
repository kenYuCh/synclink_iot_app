import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart';
import 'package:serverpod_auth_idp_flutter/widgets.dart';
import 'package:synclinkiotapp_client/synclinkiotapp_client.dart';



class SignInPage extends StatelessWidget {
  final Client client;
  const SignInPage({required this.client, super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SignInWidget(
        client: client,
        disableEmailSignInWidget: false,
        disableGoogleSignInWidget: false,
        disableAppleSignInWidget: true,
        emailSignInWidget:EmailSignInWidget(
          client: client,
          onAuthenticated: () {
            if (kDebugMode) {
              print("Email onAuthenticated");
            }
          },
          onError:(error) {
            if (kDebugMode) {
              print("Email onError: $error");
            }
          },
          emailValidation:(email) {
            if (kDebugMode) {
              print("Email emailValidation: $email");
            }
          },
          verificationCodeConfig: VerificationCodeConfig(
            resendCountdownDuration: const Duration(minutes: 1),
          ),
        ),
        onError: (error) {
          if (kDebugMode) {
            print("error: $error");
          }
          // Handle errors
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Error: $error')),
          );
        },
      ),
    );
  }
}



// zX7798735@zx


