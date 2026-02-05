import 'package:flutter/material.dart';
import 'package:flutter_dialogwindows_1/resultPage.dart';

class RegistrationPage extends StatefulWidget {
  const RegistrationPage ({super.key});
  
  @override
  State<RegistrationPage> createState() => _RegistrationPageState();

  
}

class _RegistrationPageState extends State<RegistrationPage> {
  
  final _formKey = GlobalKey<FormState>();

  final nameController = TextEditingController();
  final sureNameController = TextEditingController();
  final phoneController = TextEditingController();
  final emailController = TextEditingController();
  final loginController = TextEditingController();
  final passwordController = TextEditingController();
  final repeatPasswordController = TextEditingController();

  @override
  void dispose() {
    nameController.dispose();
    sureNameController.dispose();
    phoneController.dispose();
    emailController.dispose();
    loginController.dispose();
    passwordController.dispose();
    repeatPasswordController.dispose();
  }

  void submitForm(){
    if (_formKey.currentState!.validate()) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Успешно зарегестрированы!')),
      );
      Navigator.push(context, MaterialPageRoute(builder: (_)=>ResultPage(name: nameController.text, email: emailController.text, login: loginController.text, phone: phoneController.text, sureName: sureNameController.text)));
    }
  }
  
  @override
  Widget build(BuildContext context) {
   return Scaffold(
    appBar: AppBar(
      title: Text('Регистрация'),
    ),
    body: SingleChildScrollView(
      padding: EdgeInsets.all(16),
      child: Form(
        key: _formKey,
        child: Column(
          children: [
              buildTextField(
                controller: nameController,
                label: 'Имя',
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Введите имя';
                  }
                  if (!RegExp(r'^[a-zA-Zа-яА-Я]+$').hasMatch(value)) {
                    return 'Только буквы';
                  }
                  return null;
                },
              ),
              buildTextField(controller: sureNameController, label: 'Фамилия', validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Введите фамилию';
                }
                if (!RegExp(r'^[a-zA-Zа-яА-Я]+$').hasMatch(value)) {
                  return 'Только буквы';
                }
                return null;
              }),
              buildTextField(controller: phoneController, label: 'номер телефона', validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Введите номер телефона';
                }
                if (!RegExp(r'^\d*$').hasMatch(value)) {
                  return 'Только цифры';
                }
                return null;
              }),
              buildTextField(controller: emailController, label: 'Введите ваш email', validator: (value) {
                if (value==null || value.isEmpty){
                  return 'Введите ваш еmail';
                }
                return null;
              }),
              buildTextField(controller: loginController, label: 'Введите ваш логин', validator: (value) {
                if (value==null || value.isEmpty) {
                  return 'Введите ваш логин';
                }
                return null;
              }),
              buildTextField(controller: passwordController, label: 'Введите пароль', validator: (value){
                if (value==null || value.isEmpty){
                  return 'Введите пароль';
                }
                return null;
              }),

              ElevatedButton(onPressed: () => showConfirmDialog(context), child: Text('ОК'))
          ],
        ),
        ),
    ),
   );

  }

  Widget buildTextField({
    required TextEditingController controller,
    required String label,
    String? hint,
    bool obscusion = false,
    TextInputType keyBoardType = TextInputType.text,
    required String? Function(String?) validator, 
  }) {
    return Padding(padding: EdgeInsets.only(bottom: 16),
    child: TextFormField(
      controller: controller,
      obscureText: obscusion,
      keyboardType: keyBoardType,
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        border: OutlineInputBorder(),
      ),
      validator: validator,
    ),
    );
  }
   void showConfirmDialog(BuildContext context) {
    showDialog(context: context, builder: (context) {
      return AlertDialog(
        title:  Text('Потверждение регистрации'),
        content: Text('Вы уверены?'),
        actions: [
          TextButton(onPressed: ()=>Navigator.pop(context), child: Text('Отмена')),
          ElevatedButton(onPressed: () {
            if (
      nameController.text.isEmpty ||
      sureNameController.text.isEmpty ||
      phoneController.text.isEmpty ||
      emailController.text.isEmpty ||
      loginController.text.isEmpty ||
      passwordController.text.isEmpty
    ) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Заполни все поля!')),
      );
      return; 
    }
            Navigator.push(context, MaterialPageRoute(builder: (_) => ResultPage(name: nameController.text, email: emailController.text, login: loginController.text, phone: phoneController.text, sureName: sureNameController.text)));
          }, child: Text('ОК'))
        ],
      );
    });
  }
}