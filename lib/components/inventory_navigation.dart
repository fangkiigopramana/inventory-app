import 'package:flutter/material.dart';

class InventoryNavigation extends StatefulWidget {
  const InventoryNavigation({super.key});

  @override
  State<InventoryNavigation> createState() => _InventoryNavigationState();
}

class _InventoryNavigationState extends State<InventoryNavigation> {
  int currentPageIndex = 0;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);

    return Scaffold(
      bottomNavigationBar: NavigationBar(
        onDestinationSelected: (int index) {
          setState(() {
            currentPageIndex = index;
          });
        },
        indicatorColor: Colors.amber,
        selectedIndex: currentPageIndex,
        destinations: const <Widget>[
          NavigationDestination(
            selectedIcon: Icon(Icons.dashboard),
            icon: Icon(Icons.dashboard_outlined),
            label: 'Dashboard',
          ),
          NavigationDestination(
            selectedIcon: Icon(Icons.inventory_2),
            icon: Icon(Icons.inventory_2_outlined),
            label: 'Barang',
          ),
          NavigationDestination(
            selectedIcon: Icon(Icons.login),
            icon: Icon(Icons.login_outlined),
            label: 'Masuk',
          ),
          NavigationDestination(
            selectedIcon: Icon(Icons.logout),
            icon: Icon(Icons.logout_outlined),
            label: 'Keluar',
          ),
        ],
      ),
      body: <Widget>[
        /// Dashboard Page
        Card(
          shadowColor: Colors.transparent,
          margin: const EdgeInsets.all(8.0),
          child: SizedBox.expand(
            child: Center(
              child: Text('Dashboard Page',
                  style: theme.textTheme.titleLarge),
            ),
          ),
        ),

        /// Barang Page
        ListView(
          padding: const EdgeInsets.all(8.0),
          children: const [
            Card(
              child: ListTile(
                leading: Icon(Icons.inventory_2),
                title: Text('Barang A'),
                subtitle: Text('Stok: 10'),
              ),
            ),
            Card(
              child: ListTile(
                leading: Icon(Icons.inventory_2),
                title: Text('Barang B'),
                subtitle: Text('Stok: 25'),
              ),
            ),
          ],
        ),

        /// Barang Masuk Page
        Center(
          child: ElevatedButton.icon(
            onPressed: () {
              // nanti form tambah barang masuk
            },
            icon: const Icon(Icons.add),
            label: const Text("Tambah Barang Masuk"),
          ),
        ),

        /// Barang Keluar Page
        Center(
          child: ElevatedButton.icon(
            onPressed: () {
              // nanti form tambah barang keluar
            },
            icon: const Icon(Icons.remove),
            label: const Text("Tambah Barang Keluar"),
          ),
        ),
      ][currentPageIndex],
    );
  }
}
