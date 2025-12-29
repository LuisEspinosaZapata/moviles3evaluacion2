import 'package:flutter/material.dart';
import 'transfer_screen.dart';
import 'deposit_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int index = 0;

  final screens = [
    const TransferScreen(),
    const DepositScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: screens[index],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: index,
        onTap: (i) => setState(() => index = i),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.send), label: "Transferencias"),
          BottomNavigationBarItem(icon: Icon(Icons.list), label: "Depósitos"),
        ],
      ),
    );
  }
}
