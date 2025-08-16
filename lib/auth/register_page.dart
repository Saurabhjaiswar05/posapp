import 'package:bcs/auth/login_page.dart';
import 'package:bcs/services/authapiservice.dart';
import 'package:bcs/services/roleapiservice.dart';
import 'package:flutter/material.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({Key? key}) : super(key: key);

  @override
  _RegisterPageState createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  //  Map<String, dynamic>? roleId;
  String? _selectedWebUrl;

  final _formKey = GlobalKey<FormState>();
  // final TextEditingController _roleIdController = TextEditingController();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _mobileController = TextEditingController();
  final TextEditingController _clientUrlController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _passwordConfirmController =
  TextEditingController();

  bool _isLoading = false;

  @override
  void dispose() {
    // _roleIdController.dispose();
    _nameController.dispose();
    _emailController.dispose();
    _mobileController.dispose();
    _clientUrlController.dispose();
    _passwordController.dispose();
    _passwordConfirmController.dispose();
    super.dispose();
  }

  void _submit() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _isLoading = true);

    final data = {
      'role_id': roleId,
      'name': _nameController.text.trim(),
      'email': _emailController.text.trim(),
      'mobile': _mobileController.text.trim(),
      'client_url': _selectedWebUrl,
      'password': _passwordController.text,
      'password_confirmation': _passwordConfirmController.text,
    };

    final response = await AuthApiServices().register(data);
    print("API Register Response: $response");

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => LoginPage()),
    );
    // setState(() => _isLoading = false);
    // Navigate or show success
  }

  int? roleId;
  List<dynamic>? urls;

  // Fetch roles from API
  Future<void> fetchRoles() async {
    final response = await RoleApiService().clientRole();

    // print("roles : ${response?['id']}");

    setState(() {
      roleId = response?['id'];
    });

    print('Set roleId : $roleId');
  }

  // Fetch roles from API
  Future<void> fetchUrls() async {
    final response = await RoleApiService().clientUrls();

    // print("urls : ${response}");

    final data = response?['data'];
    if (data != null && data.isNotEmpty) {
      setState(() {
        urls = data;
        _selectedWebUrl ??= data[0]['web_url']; // select first by default
      });
    }
    print('set Urls : $urls');
  }

  @override
  void initState() {
    super.initState();
    fetchRoles();
    fetchUrls();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF3A7BD5), Color(0xFF00D2FF)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Card(
              elevation: 8,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Form(
                  key: _formKey,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text('Create Account', textAlign: TextAlign.center),
                      const SizedBox(height: 16),

                      // Name
                      TextFormField(
                        controller: _nameController,
                        decoration: const InputDecoration(
                          prefixIcon: Icon(Icons.person),
                          labelText: 'Name',
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter name';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 12),

                      // Email
                      TextFormField(
                        controller: _emailController,
                        keyboardType: TextInputType.emailAddress,
                        decoration: const InputDecoration(
                          prefixIcon: Icon(Icons.email),
                          labelText: 'Email',
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter email';
                          }
                          if (!value.contains('@')) {
                            return 'Enter a valid email';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 12),

                      // Mobile
                      TextFormField(
                        controller: _mobileController,
                        keyboardType: TextInputType.phone,
                        decoration: const InputDecoration(
                          prefixIcon: Icon(Icons.phone_android),
                          labelText: 'Mobile',
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter mobile number';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 12),

                      urls == null
                          ? CircularProgressIndicator()
                          : DropdownButtonFormField<String>(
                            value:
                                _selectedWebUrl != null &&
                                        urls!.any(
                                          (u) =>
                                              u['web_url'] == _selectedWebUrl,
                                        )
                                    ? _selectedWebUrl
                                    : null,
                            decoration: const InputDecoration(
                              prefixIcon: Icon(Icons.link),
                              labelText: 'Client URL',
                            ),
                            items:
                                urls!
                                    .map<String>((u) => u['web_url'] as String)
                                    .toSet() // Remove duplicates
                                    .map((webUrl) {
                                      final displayName =
                                          urls!.firstWhere(
                                            (u) => u['web_url'] == webUrl,
                                            orElse: () => {'name': webUrl},
                                          )['name'];
                                      return DropdownMenuItem(
                                        value: webUrl,
                                        child: Text(displayName),
                                      );
                                    })
                                    .toList(),
                            onChanged:
                                (val) => setState(() => _selectedWebUrl = val),
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'Please select a client URL';
                              }
                              return null;
                            },
                          ),
                      const SizedBox(height: 12),
                      // Password
                      TextFormField(
                        controller: _passwordController,
                        obscureText: true,
                        decoration: const InputDecoration(
                          prefixIcon: Icon(Icons.lock),
                          labelText: 'Password',
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter password';
                          }
                          if (value.length < 6) {
                            return 'Minimum 6 characters';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 12),

                      // Confirm Password
                      TextFormField(
                        controller: _passwordConfirmController,
                        obscureText: true,
                        decoration: const InputDecoration(
                          prefixIcon: Icon(Icons.lock_outline),
                          labelText: 'Confirm Password',
                        ),
                        validator: (value) {
                          if (value != _passwordController.text) {
                            return 'Passwords do not match';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 24),

                      // Register Button
                      SizedBox(
                        height: 48,
                        child: ElevatedButton(
                          onPressed: _isLoading ? null : _submit,
                          style: ElevatedButton.styleFrom(
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          child:
                              _isLoading
                                  ? const CircularProgressIndicator(
                                    valueColor: AlwaysStoppedAnimation(
                                      Colors.white,
                                    ),
                                  )
                                  : const Text(
                                    'Register',
                                    style: TextStyle(fontSize: 16),
                                  ),
                        ),
                      ),

                      const SizedBox(height: 16),
                      // Back to Login
                      TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: const Text('Already have an account? Login'),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
