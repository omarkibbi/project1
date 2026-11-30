
import 'package:material_ui/material_ui.dart';
import 'result.dart';

class ConverterPage extends StatefulWidget {
  final String category;

  const ConverterPage(this.category, {super.key});

  @override
  State<ConverterPage> createState() => _ConverterPageState();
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

  // Change units depending on the conversion type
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

  // Simple drop-down widget
  Widget dropdown(
      String value,
      List<String> items,
      Function(String?) onChanged,
      ) {
    return DropdownButtonFormField<String>(
      initialValue: value,
      isExpanded: true,
      dropdownColor: Colors.black,
      style: TextStyle(
        color: Colors.white,
        fontSize: 20,
      ),
      decoration: InputDecoration(
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: Colors.white),
        ),
      ),
      items: items.map((item) {
        return DropdownMenuItem<String>(
          value: item,
          child: Text(item),
        );
      }).toList(),
      onChanged: onChanged,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(30),
          child: Column(
            crossAxisAlignment:
            CrossAxisAlignment.stretch,
            children: [
              SizedBox(height: 25),

              Text(
                'ConversionApp',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),

              SizedBox(height: 40),

              Text(
                'Conversion Type',
                style: TextStyle(fontSize: 20),
              ),

              SizedBox(height: 10),

              dropdown(
                category,
                ['Currency', 'Length', 'Weight', 'Speed'],
                    (value) {
                  setState(() {
                    category = value!;
                    changeUnits();
                  });
                },
              ),

              SizedBox(height: 25),

              Text(
                'Amount',
                style: TextStyle(fontSize: 20),
              ),

              SizedBox(height: 10),

              TextField(
                controller: amountController,
                keyboardType:
                TextInputType.numberWithOptions(
                  decimal: true,
                ),
                style: TextStyle(fontSize: 20),
                decoration: InputDecoration(
                  hintText: 'Enter amount',
                  enabledBorder: OutlineInputBorder(
                    borderRadius:
                    BorderRadius.circular(10),
                    borderSide: BorderSide(
                      color: Colors.white,
                    ),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius:
                    BorderRadius.circular(10),
                    borderSide: BorderSide(
                      color: Colors.white,
                      width: 2,
                    ),
                  ),
                ),
              ),

              SizedBox(height: 25),

              Text(
                'From',
                style: TextStyle(fontSize: 20),
              ),

              SizedBox(height: 10),

              dropdown(from, units, (value) {
                setState(() {
                  from = value!;
                });
              }),

              SizedBox(height: 15),

              // Swap button
              Center(
                child: IconButton(
                  icon: Icon(
                    Icons.swap_vert,
                    color: Colors.white,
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

              Text(
                'To',
                style: TextStyle(fontSize: 20),
              ),

              SizedBox(height: 10),

              dropdown(to, units, (value) {
                setState(() {
                  to = value!;
                });
              }),

              SizedBox(height: 15),

              Text(
                error,
                style: TextStyle(color: Colors.red),
              ),

              SizedBox(height: 20),

              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  foregroundColor: Colors.black,
                  minimumSize: Size(0, 60),
                  shape: RoundedRectangleBorder(
                    borderRadius:
                    BorderRadius.circular(10),
                  ),
                ),
                child: Text(
                  'Convert',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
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
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    amountController.dispose();
    super.dispose();
  }
}
