
import 'package:material_ui/material_ui.dart';
import 'converter.dart';
import 'settings.dart';

class HomePage extends StatelessWidget {
  final bool isDarkMode;
  final Function(bool) changeTheme;

  const HomePage(
      this.isDarkMode,
      this.changeTheme, {
        super.key,
      });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [
          IconButton(
            icon: Icon(Icons.settings),
            iconSize: 28,
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => SettingsPage(
                    isDarkMode: isDarkMode,
                    changeTheme: changeTheme,
                  ),
                ),
              );
            },
          ),
        ],
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(25),

          child: Column(
            crossAxisAlignment:
            CrossAxisAlignment.stretch,

            children: [
              SizedBox(height: 15),

              Text(
                'ConversionApp',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                ),
              ),

              SizedBox(height: 70),

              OutlinedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>
                          ConverterPage('Currency'),
                    ),
                  );
                },
                child: Row(
                  mainAxisAlignment:
                  MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Currency'),
                    Icon(Icons.chevron_right),
                  ],
                ),
              ),

              SizedBox(height: 20),

              OutlinedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>
                          ConverterPage('Length'),
                    ),
                  );
                },
                child: Row(
                  mainAxisAlignment:
                  MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Length'),
                    Icon(Icons.chevron_right),
                  ],
                ),
              ),

              SizedBox(height: 20),

              OutlinedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>
                          ConverterPage('Weight'),
                    ),
                  );
                },
                child: Row(
                  mainAxisAlignment:
                  MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Weight'),
                    Icon(Icons.chevron_right),
                  ],
                ),
              ),

              SizedBox(height: 20),

              OutlinedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>
                          ConverterPage('Speed'),
                    ),
                  );
                },
                child: Row(
                  mainAxisAlignment:
                  MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Speed'),
                    Icon(Icons.chevron_right),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
