import 'package:flutter/material.dart';
import 'package:pertemuan01/dashboard_page.dart';
import 'package:pertemuan01/api_service.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  //1. tambahkan globalkey untkuk form
  final _formKey = GlobalKey<FormState>();
  //1. Variabel state untuk melacak visibilitas password
  bool _isPasswordVisible = false;
  //2. Controller untuk email & password
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('LogiTrack - Login'),
        backgroundColor: Colors.blueAccent,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        //2. bungkus coloum dengan form dan berikan key
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              //Ikon atau Logo
              const Icon(
                Icons.local_shipping,
                size: 80,
                color: Colors.blueAccent,
              ),
              const SizedBox(height: 48),

              //TextField Email (pakai controller)
              TextFormField(
                controller: _emailController,
                decoration: const InputDecoration(
                  labelText: 'Email',
                  border: OutlineInputBorder(),
                ), // tmabah validator untuk email
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter your email';
                  }
                  // Cek format email sederhana
                  if (!RegExp(r'^[^@]+@[^@]+\.[^@]+').hasMatch(value)) {
                    return 'Please enter a valid email address';
                  }
                  return null; // valid
                },
              ),
              const SizedBox(height: 16),

              //TextField Password Interaktif
              TextFormField(
                controller: _passwordController,
                obscureText: !_isPasswordVisible, // tergantung state
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter your password';
                  }
                  if (value.length < 6) {
                    return 'Password must be at least 6 characters long';
                  }
                  return null; // valid
                },
                decoration: InputDecoration(
                  labelText: 'Password',
                  border: const OutlineInputBorder(),
                  // Tambahkan ikon di ujung kanan
                  suffixIcon: IconButton(
                    icon: Icon(
                      _isPasswordVisible
                          ? Icons.visibility
                          : Icons.visibility_off,
                    ),
                    onPressed: () {
                      // Ubah state visibilitas password
                      setState(() {
                        _isPasswordVisible = !_isPasswordVisible;
                      });
                    },
                  ),
                ),
              ),

              const SizedBox(height: 32),

              //Button Login
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: () async {
                    //1. Cek validasi form
                    if (_formKey.currentState!.validate()) {
                      // Jika valid, lakukan proses login (di sini hanya navigasi)
                      print ('From valid!');
                      print('Email: ${_emailController.text}');
                      print('Password: ${_passwordController.text}');

                      //navigasi ke dashboard
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const DashboardPage(),
                        ),
                      );
                    } else {
                      //jika form tidak valid, tampilkan pesan di console
                      print('Form not valid');
                    }
                  },
                  child: const Text('LOGIN', style: TextStyle(fontSize: 18)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
