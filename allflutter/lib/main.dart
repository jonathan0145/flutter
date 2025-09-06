import 'package:flutter/material.dart';

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Lenguajes de Programación',
      theme: ThemeData(primarySwatch: Colors.yellow),
      home: HomeScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class HomeScreen extends StatefulWidget {
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedDrawerIndex = 0;

  final List<Map<String, String>> languages = [
    {
      'name': 'Python',
      'desc': 'Lenguaje interpretado, fácil de aprender.',
      'img': 'assets/images/python.png'
    },
    {
      'name': 'Java',
      'desc': 'Popular en aplicaciones empresariales.',
      'img': 'assets/images/java.png'
    },
    {
      'name': 'C++',
      'desc': 'Potente para sistemas y videojuegos.',
      'img': 'assets/images/cpp.png'
    },
    {
      'name': 'JavaScript',
      'desc': 'Esencial para desarrollo web.',
      'img': 'assets/images/js.png'
    },
    {
      'name': 'Dart',
      'desc': 'Lenguaje de Flutter.',
      'img': 'assets/images/dart.png'
    },
    {
      'name': 'Kotlin',
      'desc': 'Recomendado para Android.',
      'img': 'assets/images/kotlin.png'
    },
    {
      'name': 'Swift',
      'desc': 'Lenguaje de iOS.',
      'img': 'assets/images/swift.png'
    },
    {
      'name': 'Ruby',
      'desc': 'Fácil y productivo.',
      'img': 'assets/images/ruby.png'
    },
    {
      'name': 'Go',
      'desc': 'Eficiente y concurrente.',
      'img': 'assets/images/go.png'
    },
    {
      'name': 'PHP',
      'desc': 'Popular en desarrollo web.',
      'img': 'assets/images/php.png'
    },
  ];

  void _onSelectDrawer(int index) {
    setState(() {
      _selectedDrawerIndex = index;
      Navigator.pop(context);
    });
  }

  void _showMessage(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(msg)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Lenguajes de Programación'),
        actions: [
          IconButton(
            icon: Icon(Icons.info),
            onPressed: () => _showMessage('Información de la app'),
            tooltip: 'Información',
          ),
          IconButton(
            icon: Icon(Icons.favorite),
            onPressed: () => _showMessage('¡Gracias por usar la app!'),
            tooltip: 'Favorito',
          ),
        ],
      ),
      drawer: Drawer(
        child: ListView(
          children: [
            DrawerHeader(
              decoration: BoxDecoration(color: Colors.blue),
              child: Text('Menú', style: TextStyle(color: Colors.white, fontSize: 24)),
            ),
            ListTile(
              leading: Icon(Icons.list),
              title: Text('Ver lista'),
              selected: _selectedDrawerIndex == 0,
              onTap: () => _onSelectDrawer(0),
            ),
            ListTile(
              leading: Icon(Icons.view_module),
              title: Text('Ver CardView'),
              selected: _selectedDrawerIndex == 1,
              onTap: () => _onSelectDrawer(1),
            ),
          ],
        ),
      ),
      body: _selectedDrawerIndex == 0
          ? ListView.builder(
              itemCount: languages.length,
              itemBuilder: (context, index) => ListTile(
                leading: Image.asset(
                  languages[index]['img']!,
                  width: 40,
                  height: 40,
                  errorBuilder: (context, error, stackTrace) => Icon(Icons.code),
                ),
                title: Text(languages[index]['name']!),
                subtitle: Text(languages[index]['desc']!),
              ),
            )
          : ListView.builder(
              itemCount: languages.length,
              itemBuilder: (context, index) => Card(
                margin: EdgeInsets.all(10),
                child: Column(
                  children: [
                    Image.asset(
                      languages[index]['img']!,
                      height: 120,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) => Icon(Icons.code, size: 80),
                    ),
                    ListTile(
                      title: Text(languages[index]['name']!, style: TextStyle(fontWeight: FontWeight.bold)),
                      subtitle: Text(languages[index]['desc']!),
                    ),
                  ],
                ),
              ),
            ),
    );
  }
}