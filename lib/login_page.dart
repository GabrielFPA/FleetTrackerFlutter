import 'package:fleettracker_app/home_page.dart';
import 'package:fleettracker_app/tela_exibicao.dart';
import 'package:flutter/material.dart';

class LoginPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: AuthPage(),
    );
  }
}

class AuthPage extends StatelessWidget {

  var emailController = TextEditingController();
  var senhaController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Bem-vindo", style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.blueAccent,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {},
          )
        ],
      ),
      backgroundColor: Color.fromRGBO(248, 248, 246, 100),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.account_circle,
              size: 90,
              color: Colors.grey,
            ),
            SizedBox(height: 20),
            SizedBox(
              child: Padding(
                padding: EdgeInsets.only(left: 16.0, right: 16.0),
                child: TextField(
                  controller: emailController,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(),
                    labelText: "Email",
                  ),),
              ),
            ),
            // const SizedBox(height: 10),
            SizedBox(
              child: Padding(
                padding: EdgeInsets.all(16.0),
                child: TextField(
                  controller: senhaController,
                  obscureText: true,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(),
                    labelText: "Senha",
                  ),),
              ),
            ),
            FilledButton(
              onPressed: () {
                Navigator.push(
                  context, 
                  MaterialPageRoute(builder: (context) => HomePage()));
            }, 
            child: Text("Login"))
          ],
        ),
      ),
    );
  }
}


// class LoginPage extends StatefulWidget {
//   const LoginPage({super.key});

//   @override
//   State<LoginPage> createState() => _LoginPageState();
// }

// class _LoginPageState extends State<LoginPage> {

//   bool loading = false;

//   Future<void> loginGoogle() async {
//     try {
//       setState(() => loading = true);

//       final GoogleSignInAccount? googleUser =
//           await GoogleSignIn().signIn();

//       if (googleUser == null) {
//         setState(() => loading = false);
//         return;
//       }

//       final googleAuth = await googleUser.authentication;

//       final credential = GoogleAuthProvider.credential(
//         accessToken: googleAuth.accessToken,
//         idToken: googleAuth.idToken,
//       );

//       await FirebaseAuth.instance.signInWithCredential(credential);

//     } catch (e) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text("Erro: $e")),
//       );
//     } finally {
//       setState(() => loading = false);
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Center(
//         child: loading
//             ? const CircularProgressIndicator()
//             : ElevatedButton(
//                 onPressed: loginGoogle,
//                 child: const Text("Entrar com Google"),
//               ),
//       ),
//     );
//   }
// }


// class HomePage extends StatelessWidget {
//   const HomePage({super.key});

//   Future<void> logout() async {
//     await GoogleSignIn().signOut();
//     await FirebaseAuth.instance.signOut();
//   }

//   @override
//   Widget build(BuildContext context) {

//     final user = FirebaseAuth.instance.currentUser!;

//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("Bem-vindo"),
//         actions: [
//           IconButton(
//             icon: const Icon(Icons.logout),
//             onPressed: logout,
//           )
//         ],
//       ),
//       body: Center(
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [

//             const Icon(
//               Icons.account_circle,
//               size: 90,
//               color: Colors.grey,
//             ),

//             const SizedBox(height: 20),

//             Text(
//               user.displayName ?? "Usuário",
//               style: const TextStyle(
//                 fontSize: 22,
//                 fontWeight: FontWeight.bold,
//               ),
//             ),

//             const SizedBox(height: 10),

//             Text(
//               user.email ?? "",
//               style: const TextStyle(fontSize: 16),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }