
import 'package:material_ui/material_ui.dart';

class SimpleInterestPage extends StatefulWidget {
  const SimpleInterestPage({super.key});

  @override
  State<SimpleInterestPage> createState() => _SimpleInterestPageState();
}

class _SimpleInterestPageState extends State<SimpleInterestPage> {

  // Controllers
  final TextEditingController principalController =
      TextEditingController();

  final TextEditingController timeController =
      TextEditingController();

  final TextEditingController rateController =
      TextEditingController();

  // Variables
  String? result;

  final _gap = const SizedBox(height: 8);
  final _globalKey = GlobalKey<FormState>();

  // Operation
  void calculate() {

    if (!_globalKey.currentState!.validate()) return;

    final principal =
        double.parse(principalController.text.trim());

    final time =
        double.parse(timeController.text.trim());

    final rate =
        double.parse(rateController.text.trim());

    // Business Logic
    final answer = (principal * time * rate) / 100;

    setState(() {
      result = answer.toString();
    });
  }

  // Dispose controllers
  @override
  void dispose() {
    principalController.dispose();
    timeController.dispose();
    rateController.dispose();

    super.dispose();
  }

  // UI
  @override
  Widget build(BuildContext context) {
    return SizedBox.expand(
      child: Container(
        color: Colors.lightGreen,
        child: Form(
          key: _globalKey,
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: SingleChildScrollView(
              child: Column(
                children: [

                  const Text(
                    "Simple Interest",
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  _gap,

                  // Principal
                  MyTextFormFieldWidget(
                    controller: principalController,
                    labelText: "Enter the principal amount",
                    errorText: "Please enter the principal amount",
                  ),

                  _gap,

                  // Time
                  MyTextFormFieldWidget(
                    controller: timeController,
                    labelText: "Enter the time",
                    errorText: "Please enter the time",
                  ),

                  _gap,

                  // Rate
                  MyTextFormFieldWidget(
                    controller: rateController,
                    labelText: "Enter the rate",
                    errorText: "Please enter the rate",
                  ),

                  _gap,

                  // Calculate Button
                  MyButtonWidget(
                    text: "Calculate Simple Interest",
                    onPressed: calculate,
                  ),

                  _gap,

                  // Result
                  Text(
                    result ?? "Result will appear here",
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// Reusable Text Form Field Widget
class MyTextFormFieldWidget extends StatelessWidget {
  const MyTextFormFieldWidget({
    super.key,
    required this.controller,
    required this.labelText,
    required this.errorText,
  });

  final TextEditingController controller;
  final String labelText;
  final String errorText;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      keyboardType: const TextInputType.numberWithOptions(decimal: true),
      decoration: InputDecoration(
        labelText: labelText,
        border: const OutlineInputBorder(),
      ),
      validator: (value) =>
          value == null || value.trim().isEmpty ? errorText : null,
    );
  }
}

// Reusable Button Widget
class MyButtonWidget extends StatelessWidget {
  const MyButtonWidget({
    super.key,
    required this.text,
    required this.onPressed,
  });

  final String text;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: onPressed,
        child: Text(text),
      ),
    );
  }
}
