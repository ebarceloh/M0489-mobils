import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'M0489 - Form C',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: const FormCPage(),
    );
  }
}

class FormCPage extends StatefulWidget {
  const FormCPage({super.key});

  @override
  State<FormCPage> createState() => _FormCPageState();
}

class _FormCPageState extends State<FormCPage> {
  final _formKey = GlobalKey<FormBuilderState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: const Text('Eloi Barceló Huerta'),
      ),
      body: Material(
        color: Colors.transparent,
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: FormBuilder(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Opcions', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                FormBuilderRadioGroup(
                  name: 'radio',
                  options: const [
                    FormBuilderFieldOption(value: 'Flutter'),
                    FormBuilderFieldOption(value: 'Android'),
                    FormBuilderFieldOption(value: 'Chrome OS'),
                  ],
                ),

                const SizedBox(height: 30),

                const Text('Switch', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                FormBuilderSwitch(
                  name: 'switch',
                  title: const Text('This is a switch'),
                ),
              ],
            ),
          ),
        ),
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: () {
          _formKey.currentState?.saveAndValidate();
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Formulari guardat amb èxit!')),
          );
        },
        child: const Icon(Icons.check),
      ),
    );
  }
}