
import 'package:material_ui/material_ui.dart';

class ResultPage extends StatelessWidget {
  final double amount;
  final String from;
  final String to;

  const ResultPage(
      this.amount,
      this.from,
      this.to, {
        super.key,
      });

  // Conversion formulas
  double convert(double number) {
    if (from == to) {
      return number;
    }

    // Currency conversions

    if (from == 'USD' && to == 'EUR') {
      return number * 0.9216;
    }

    if (from == 'EUR' && to == 'USD') {
      return number / 0.9216;
    }

    if (from == 'USD' && to == 'LBP') {
      return number * 89500;
    }

    if (from == 'LBP' && to == 'USD') {
      return number / 89500;
    }

    if (from == 'EUR' && to == 'LBP') {
      return number / 0.9216 * 89500;
    }

    if (from == 'LBP' && to == 'EUR') {
      return number / 89500 * 0.9216;
    }

    // Length conversions

    if (from == 'Meter' && to == 'Kilometer') {
      return number / 1000;
    }

    if (from == 'Kilometer' && to == 'Meter') {
      return number * 1000;
    }

    if (from == 'Meter' && to == 'Centimeter') {
      return number * 100;
    }

    if (from == 'Centimeter' && to == 'Meter') {
      return number / 100;
    }

    if (from == 'Kilometer' && to == 'Centimeter') {
      return number * 100000;
    }

    if (from == 'Centimeter' && to == 'Kilometer') {
      return number / 100000;
    }

    // Weight conversions

    if (from == 'Kilogram' && to == 'Gram') {
      return number * 1000;
    }

    if (from == 'Gram' && to == 'Kilogram') {
      return number / 1000;
    }

    if (from == 'Kilogram' && to == 'Pound') {
      return number * 2.20462;
    }

    if (from == 'Pound' && to == 'Kilogram') {
      return number / 2.20462;
    }

    if (from == 'Gram' && to == 'Pound') {
      return number / 1000 * 2.20462;
    }

    if (from == 'Pound' && to == 'Gram') {
      return number / 2.20462 * 1000;
    }

    // Speed conversions

    if (from == 'KPH' && to == 'MPH') {
      return number / 1.609344;
    }

    if (from == 'MPH' && to == 'KPH') {
      return number * 1.609344;
    }

    return number;
  }

  // Display information in a row
  Widget detailRow(String label, String value) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Expanded(
            child: Text(
              label,
              style: TextStyle(fontSize: 16),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: TextStyle(fontSize: 16),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    double result = convert(amount);
    double rate = convert(1);

    bool isCurrency =
        from == 'USD' ||
            from == 'EUR' ||
            from == 'LBP';

    return Scaffold(
      backgroundColor: Colors.black,

      appBar: AppBar(
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
        centerTitle: true,
        title: Text(
          'ConversionApp',
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: SingleChildScrollView(
        padding: EdgeInsets.all(30),
        child: Column(
          crossAxisAlignment:
          CrossAxisAlignment.stretch,
          children: [
            SizedBox(height: 35),

            Text(
              'Conversion Result',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),

            SizedBox(height: 25),

            Divider(color: Colors.grey),

            SizedBox(height: 20),

            Text(
              '$amount $from',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 30),
            ),

            SizedBox(height: 10),

            Text(
              '=',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 32),
            ),

            SizedBox(height: 10),

            Text(
              '${result.toStringAsFixed(2)} $to',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 40,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),

            SizedBox(height: 25),

            Divider(color: Colors.grey),

            SizedBox(height: 15),

            detailRow('Amount', '$amount'),
            detailRow('From', from),
            detailRow('To', to),

            detailRow(
              isCurrency
                  ? 'Exchange Rate'
                  : 'Conversion Rate',
              '1 $from = ${rate.toStringAsPrecision(5)} $to',
            ),

            SizedBox(height: 15),

            Divider(color: Colors.grey),

            SizedBox(height: 30),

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
                'New Conversion',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
              onPressed: () {
                Navigator.popUntil(
                  context,
                      (route) => route.isFirst,
                );
              },
            ),

            SizedBox(height: 20),

            OutlinedButton(
              child: Text('Back'),
              onPressed: () {
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
    );
  }
}
