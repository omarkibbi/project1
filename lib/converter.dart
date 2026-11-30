
import 'package:material_ui/material_ui.dart';
import 'result.dart';

class ConverterPage extends StatefulWidget {
  final String category;

  const ConverterPage(this.category, {super.key});

  @override
  State<ConverterPage> createState() =>
      _ConverterPageState();
}

class _ConverterPageState extends State<ConverterPage> {
  TextEditingController amountController =
  TextEditingController();

  String category = 'Currency';
  String from = 'USD';
  String to = 'EUR';

  List<String> units = ['USD', 'EUR', 'LBP'];

  String error = '';

  @override
  void initState() {
    super.initState();
    category = widget.category;
    changeUnits();
  }

  void changeUnits() {
    if (category == 'Currency') {
      units = ['USD', 'EUR', 'LBP'];
    } else if (category == 'Length') {
      units = ['Meter', 'Kilometer', 'Centimeter'];
    } else if (category == 'Weight') {
      units = ['Kilogram', 'Gram', 'Pound'];
    } else if (category == 'Speed') {
      units = ['KPH', 'MPH'];
    }

    from = units[0];
    to = units[1];
  }

  Widget dropdown(
      String value,
      List<String> items,
      Function(String?)? onChanged,
      ) {
    bool isDark =
        Theme.of(context).brightness == Brightness.dark;

    Color background =
    isDark ? Colors.black : Colors.white;

    Color foreground =
    isDark ? Colors.white : Colors.black;

    return DropdownButtonFormField<String>(
      key: ValueKey(value),
      initialValue: value,
      isExpanded: true,
      dropdownColor: background,
      iconEnabledColor: foreground,
      iconDisabledColor: foreground,

      style: TextStyle(
        color: foreground,
        fontSize: 18,
      ),

      decoration: InputDecoration(
        filled: true,
        fillColor: background,

        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
        ),

        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: foreground),
        ),

        disabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: foreground),
        ),

        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(
            color: foreground,
            width: 2,
          ),
        ),
      ),

      disabledHint: Text(
        value,
        style: TextStyle(
          color: foreground,
          fontSize: 18,
        ),
      ),

      items: items.map((item) {
        return DropdownMenuItem<String>(
          value: item,
          child: Text(
            item,
            style: TextStyle(color: foreground),
          ),
        );
      }).toList(),

      onChanged: onChanged,
    );
  }

  @override
  void dispose() {
    amountController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    bool isDark =
        Theme.of(context).brightness == Brightness.dark;

    Color background =
    isDark ? Colors.black : Colors.white;

    Color foreground =
    isDark ? Colors.white : Colors.black;

    return Scaffold(
      backgroundColor: background,

      appBar: AppBar(
        backgroundColor: background,
        foregroundColor: foreground,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,

        leading: IconButton(
          icon: Icon(
            Icons.arrow_back,
            color: foreground,
          ),
          onPressed: () {
            Navigator.pop(context);
          },
        ),

        title: Text(
          'ConversionApp',
          style: TextStyle(
            fontSize: 26,
            fontWeight: FontWeight.bold,
            color: foreground,
          ),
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

              // Conversion type
              Text(
                'Conversion Type',
                style: TextStyle(
                  fontSize: 20,
                  color: foreground,
                ),
              ),

              SizedBox(height: 10),

              dropdown(
                category,
                ['Currency', 'Length', 'Weight', 'Speed'],
                null,
              ),

              SizedBox(height: 25),

              // Amount
              Text(
                'Amount',
                style: TextStyle(
                  fontSize: 20,
                  color: foreground,
                ),
              ),

              SizedBox(height: 10),

              TextField(
                controller: amountController,

                keyboardType:
                TextInputType.numberWithOptions(
                  decimal: true,
                ),

                cursorColor: foreground,

                style: TextStyle(
                  fontSize: 20,
                  color: foreground,
                ),

                decoration: InputDecoration(
                  hintText: 'Enter amount',

                  hintStyle: TextStyle(
                    color: Colors.grey,
                  ),

                  filled: true,
                  fillColor: background,

                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide(
                      color: foreground,
                    ),
                  ),

                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide(
                      color: foreground,
                      width: 2,
                    ),
                  ),
                ),
              ),

              SizedBox(height: 25),

              // From
              Text(
                'From',
                style: TextStyle(
                  fontSize: 20,
                  color: foreground,
                ),
              ),

              SizedBox(height: 10),

              dropdown(from, units, (value) {
                setState(() {
                  from = value!;
                });
              }),

              SizedBox(height: 10),

              // Swap button
              Center(
                child: IconButton(
                  icon: Icon(
                    Icons.swap_vert,
                    color: foreground,
                    size: 30,
                  ),

                  onPressed: () {
                    setState(() {
                      String temp = from;
                      from = to;
                      to = temp;
                    });
                  },
                ),
              ),

              SizedBox(height: 10),

              // To
              Text(
                'To',
                style: TextStyle(
                  fontSize: 20,
                  color: foreground,
                ),
              ),

              SizedBox(height: 10),

              dropdown(to, units, (value) {
                setState(() {
                  to = value!;
                });
              }),

              SizedBox(height: 15),

              // Error message
              Text(
                error,
                style: TextStyle(
                  color: Colors.red,
                ),
                textAlign: TextAlign.center,
              ),

              SizedBox(height: 15),

              // Convert button
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: foreground,
                  foregroundColor: background,
                  minimumSize: Size(0, 60),

                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),

                onPressed: () {
                  double? amount = double.tryParse(
                    amountController.text,
                  );

                  if (amount == null ||
                      !amount.isFinite ||
                      amount < 0) {
                    setState(() {
                      error = 'Enter a valid amount';
                    });
                  } else {
                    setState(() {
                      error = '';
                    });

                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => ResultPage(
                          amount,
                          from,
                          to,
                        ),
                      ),
                    );
                  }
                },

                child: Text(
                  'Convert',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: background,
                  ),
                ),
              ),

              SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
