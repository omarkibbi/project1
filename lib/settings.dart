
import 'package:material_ui/material_ui.dart';

class SettingsPage extends StatefulWidget {
  final bool isDarkMode;
  final Function(bool) changeTheme;

  const SettingsPage({
    super.key,
    required this.isDarkMode,
    required this.changeTheme,
  });

  @override
  State<SettingsPage> createState() =>
      _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  bool selectedTheme = true;

  @override
  void initState() {
    super.initState();
    selectedTheme = widget.isDarkMode;
  }

  void selectTheme(bool value) {
    setState(() {
      selectedTheme = value;
    });

    widget.changeTheme(value);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Settings',
          style: TextStyle(
            fontSize: 26,
            fontWeight: FontWeight.bold,
          ),
        ),

        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(25),

          child: Column(
            crossAxisAlignment:
            CrossAxisAlignment.stretch,

            children: [
              SizedBox(height: 30),

              Text(
                'Appearance',
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                ),
              ),

              SizedBox(height: 10),

              Text(
                'Choose your preferred theme',
                style: TextStyle(fontSize: 16),
              ),

              SizedBox(height: 30),

              RadioGroup<bool>(
                groupValue: selectedTheme,

                onChanged: (bool? value) {
                  if (value != null) {
                    selectTheme(value);
                  }
                },

                child: Column(
                  children: [
                    Divider(),

                    RadioListTile<bool>(
                      title: Text(
                        'Light Mode',
                        style: TextStyle(fontSize: 20),
                      ),
                      secondary: Icon(Icons.light_mode),
                      value: false,
                    ),

                    Divider(),

                    RadioListTile<bool>(
                      title: Text(
                        'Dark Mode',
                        style: TextStyle(fontSize: 20),
                      ),
                      secondary: Icon(Icons.dark_mode),
                      value: true,
                    ),

                    Divider(),
                  ],
                ),
              ),

              SizedBox(height: 25),

              Text(
                'Changes apply automatically.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 14),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
