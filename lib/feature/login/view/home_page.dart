import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/shared_widgets/cutom_textfield.dart';
import 'package:go_router/go_router.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final TextEditingController seachfiledController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          context.push('/add_user');
        },
        child: const Icon(Icons.add),
      ),

      appBar: AppBar(
        backgroundColor: const Color.fromARGB(31, 0, 0, 0),
        title: const Text('Home', style: TextStyle(fontWeight: FontWeight.w500, fontSize: 18)),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: CustomTextField(
                    prefixIcon: Icons.search,
                    controller: seachfiledController,
                    hint: "Enter user name",
                  ),
                ),

                IconButton(
                  onPressed: () {},
                  icon: Container(
                    width: 36,
                    height: 36,
                    padding: const EdgeInsets.all(5),
                    decoration: BoxDecoration(
                      color: const Color(0xFF111111),
                      borderRadius: BorderRadius.circular(8),
                      // border: Border.all(color: const Color(0xFF0A84FF), width: 2.5),
                    ),
                    child: Image.asset(
                      'assets/logo/filter.png',
                      color: const Color.fromARGB(255, 255, 255, 255),
                      colorBlendMode: BlendMode.srcIn,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
