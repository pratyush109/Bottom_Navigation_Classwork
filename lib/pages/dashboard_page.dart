import 'package:classwork_3/pages/botttom_screen/area_of_circle_page.dart';
import 'package:classwork_3/pages/botttom_screen/arithmetic_page.dart';
import 'package:classwork_3/pages/botttom_screen/simple_interest_page.dart';
import 'package:classwork_3/pages/botttom_screen/student_details_page.dart';
import 'package:material_ui/material_ui.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  int _selectedIndex = 0;

  List<Widget> lstBottomScreen = [
    const SimpleInterestPage(),
    const AreaOfCirclePage(),
    const StudentDetailsPage(),
    const ArithmeticPage(),
  ];
  @override
Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Dashboard'), centerTitle: true),

      body: lstBottomScreen[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.percent), label: 'Simple Interest'),
          BottomNavigationBarItem(
            icon: Icon(Icons.circle_outlined),
            label: 'Area Of Circle',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.school_outlined), label: 'Student Details'),

          BottomNavigationBarItem(
            icon: Icon(Icons.calculate_outlined),
            label: 'Arithmetic ',
          ),
        ],
      backgroundColor: Colors.blue,
      selectedItemColor: Colors.white,
      unselectedItemColor: Colors.black ,
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
      ),
    );
  }
}