import 'package:material_ui/material_ui.dart';

import 'converter_tab.dart';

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
        body: const SafeArea(
          child: TabBarView(
            children: [
              ConverterTab(),
              Center(child: Text('CGPA goes here')),
            ],
          ),
        ),
      ),
    );
  }
}