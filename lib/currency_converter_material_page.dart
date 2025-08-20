import 'package:flutter/material.dart';

class CurrencyConverterMaterialPage extends StatefulWidget {
  const CurrencyConverterMaterialPage({super.key});

  @override
  State<CurrencyConverterMaterialPage> createState() =>
      _CurrencyConverterMaterialPageState();
}

class _CurrencyConverterMaterialPageState
    extends State<CurrencyConverterMaterialPage> {
  final TextEditingController _textController = TextEditingController();
  double _result = 0.0;

  // Currency conversion rates (USD -> selected currency)
  final Map<String, double> _conversionRates = {
    "INR (₹)": 86.5,
    "EUR (€)": 0.92,
    "GBP (£)": 0.79,
    "JPY (¥)": 145.3,
    "AUD (\$)": 1.52,
  };

  String _selectedCurrency = "INR (₹)";

  void _convertCurrency() {
    final input = _textController.text.trim();

    if (input.isEmpty) {
      _showSnackBar('Please enter an amount');
      return;
    }

    final value = double.tryParse(input);
    if (value == null) {
      _showSnackBar('Invalid number format');
      return;
    }

    setState(() {
      _result = value * _conversionRates[_selectedCurrency]!;
    });
  }

  void _showSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), backgroundColor: Colors.redAccent),
    );
  }

  @override
  Widget build(BuildContext context) {
    final border = OutlineInputBorder(
      borderSide: const BorderSide(width: 2.0, style: BorderStyle.solid),
      borderRadius: BorderRadius.circular(40),
    );

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          'Currency Converter',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Converted result
            Text(
              _result == 0 ? "0.00" : _result.toStringAsFixed(2),
              style: const TextStyle(
                fontSize: 48,
                fontWeight: FontWeight.bold,
                color: Color.fromARGB(255, 9, 145, 116),
              ),
            ),
            const SizedBox(height: 24),

            // Input field
            TextField(
              controller: _textController,
              style: const TextStyle(color: Colors.black),
              decoration: InputDecoration(
                hintText: 'Enter amount in USD',
                hintStyle: const TextStyle(color: Colors.grey),
                prefixIcon: const Icon(Icons.attach_money),
                prefixIconColor: Color.fromARGB(255, 9, 145, 116),
                filled: true,
                fillColor: Colors.white,
                focusedBorder: border,
                enabledBorder: border,
              ),
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
            ),
            const SizedBox(height: 16),

            // Dropdown for currency selection
            DropdownButtonFormField<String>(
              value: _selectedCurrency,
              items: _conversionRates.keys
                  .map(
                    (currency) => DropdownMenuItem(
                      value: currency,
                      child: Text(currency),
                    ),
                  )
                  .toList(),
              onChanged: (value) {
                setState(() {
                  _selectedCurrency = value!;
                });
              },
              decoration: InputDecoration(
                filled: true,
                fillColor: Colors.white,
                enabledBorder: border,
                focusedBorder: border,
              ),
            ),
            const SizedBox(height: 20),

            // Convert button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _convertCurrency,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text('Convert', style: TextStyle(fontSize: 18)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
