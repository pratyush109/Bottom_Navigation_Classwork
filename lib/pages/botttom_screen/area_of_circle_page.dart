
import 'package:material_ui/material_ui.dart';

class AreaOfCirclePage extends StatefulWidget {
  const AreaOfCirclePage({super.key});

  @override
  State<AreaOfCirclePage> createState() => _AreaOfCircleState();
}

class _AreaOfCircleState extends State<AreaOfCirclePage> {

  // Controller
  final TextEditingController radiusController =
      TextEditingController();

  // Variables
  String? result;

  final _gap = const SizedBox(height: 8);

  final _globalKey = GlobalKey<FormState>();

  // Operation
  void calculate() {

    if (!_globalKey.currentState!.validate()) return;

    final radius = double.parse(radiusController.text.trim());

    // Business Logic
    final answer = 3.14159 * radius * radius;

    setState(() {
      result = "$answer";
    });
  }

  // Dispose controller
  @override
  void dispose() {
    radiusController.dispose();
    super.dispose();
  }

  // UI
  @override
  Widget build(BuildContext context) {
    return SizedBox.expand(
      child: Container(
        color: Colors.yellow,

        child: Form(
          key: _globalKey,
          child: Padding(
            padding: const EdgeInsets.all(8.0),

            child: SingleChildScrollView(
              child: Column(
                children: [

                  const Text(
                    "Area of Circle",
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  _gap,

                  // Radius input
                  TextFormField(
                    controller: radiusController,
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    decoration: const InputDecoration(
                      labelText: "Enter the radius of a circle",
                    ),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return "Please enter the radius of a circle";
                      }

                      if (double.tryParse(value.trim()) == null) {
                        return "Please enter a valid radius";
                      }

                      return null;
                    },
                  ),

                  _gap,

                  // Calculate Button
                  ElevatedButton(
                    onPressed: calculate,
                    child: const Text("Area of Circle"),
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
