import 'package:material_ui/material_ui.dart';
import '../models/unit_category.dart';
import '../utils/unit_conversion.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Unit & CGPA Calculator'),
          bottom: const TabBar(
            tabs: [
              Tab(text: 'Converter'),
              Tab(text: 'CGPA'),
            ],
          ),
        ),
        body: SafeArea(
          child: TabBarView(
            children: [
              Center(
                child: Text(
                  '2 km = ${formatNumber(convertUnit(2, UnitCategory.length.units[2], UnitCategory.length.units[1]))} cm',
                ),
              ),
              const Center(child: Text('CGPA goes here')),
            ],
          ),
        ),
      ),
    );
  }
}