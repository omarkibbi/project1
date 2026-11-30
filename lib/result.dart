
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

  Widget detailRow(
      String label,
      String value,
      Color foreground,
      ) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Expanded(
            child: Text(
              label,
              style: TextStyle(
                fontSize: 16,
                color: foreground,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: TextStyle(
                fontSize: 16,
                color: foreground,
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    bool isDark =
        Theme.of(context).brightness == Brightness.dark;

    Color background =
    isDark ? Colors.black : Colors.white;

    Color foreground =
    isDark ? Colors.white : Colors.black;

    double result = convert(amount);
    double rate = convert(1);

    bool isCurrency =
        from == 'USD' ||
            from == 'EUR' ||
            from == 'LBP';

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
                  color: foreground,
                ),
              ),

              SizedBox(height: 25),

              Divider(color: Colors.grey),

              SizedBox(height: 20),

              Text(
                '$amount $from',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 30,
                  color: foreground,
                ),
              ),

              SizedBox(height: 10),

              Text(
                '=',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 32,
                  color: foreground,
                ),
              ),

              SizedBox(height: 10),

              Text(
                '${result.toStringAsFixed(2)} $to',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 40,
                  fontWeight: FontWeight.bold,
                  color: foreground,
                ),
              ),

              SizedBox(height: 25),

              Divider(color: Colors.grey),

              SizedBox(height: 15),

              detailRow(
                'Amount',
                '$amount',
                foreground,
              ),

              detailRow(
                'From',
                from,
                foreground,
              ),

              detailRow(
                'To',
                to,
                foreground,
              ),

              detailRow(
                isCurrency
                    ? 'Exchange Rate'
                    : 'Conversion Rate',
                '1 $from = ${rate.toStringAsPrecision(5)} $to',
                foreground,
              ),

              SizedBox(height: 15),

              Divider(color: Colors.grey),

              SizedBox(height: 30),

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
                  Navigator.popUntil(
                    context,
                        (route) => route.isFirst,
                  );
                },

                child: Text(
                  'New Conversion',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: background,
                  ),
                ),
              ),

              SizedBox(height: 20),

              OutlinedButton(
                style: OutlinedButton.styleFrom(
                  foregroundColor: foreground,
                  backgroundColor: background,
                  minimumSize: Size(0, 60),

                  side: BorderSide(
                    color: foreground,
                    width: 2,
                  ),

                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),

                onPressed: () {
                  Navigator.pop(context);
                },

                child: Text(
                  'Back',
                  style: TextStyle(
                    fontSize: 22,
                    color: foreground,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
