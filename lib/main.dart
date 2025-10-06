import 'package:flutter/material.dart';

void main() {
  runApp(const App());
}

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Conversie temperatură',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
      ),
      home: const ConversionPage(title: 'Conversie temperatură'),
    );
  }
}

class ConversionPage extends StatefulWidget {
  const ConversionPage({super.key, required this.title});
  final String title;

  @override
  State<ConversionPage> createState() => _ConversionPageState();
}

class _ConversionPageState extends State<ConversionPage> {
  final TextEditingController _controller = TextEditingController();
  String _sourceUnit = 'C';
  String _targetUnit = 'F';
  String _result = '';

  void _convert() {
    // Try parsing the value entered in the input / fallback to 0 in case of failure
    double value = double.tryParse(_controller.text) ?? 0;
    double celsius;

    // Convert anything we paste into the input into celsius, so after that we can convert easily.
    switch (_sourceUnit) {
      case 'C':
        celsius = value;
        break;
      case 'F':
        celsius = (value - 32) * 5 / 9;
        break;
      case 'K':
        celsius = value - 273.15;
      default:
        celsius = value;
        break;
    }

    // Convert the input from the user (which is celsius) into whatever gets selected.
    double converted;
    switch (_targetUnit) {
      case 'C':
        converted = celsius;
        break;
      case 'F':
        converted = celsius * 9 / 5 + 32;
        break;
      case 'K':
        converted = celsius + 273.15;
        break;
      default:
        converted = celsius;
    }

    setState(() {
      _result = converted.toStringAsFixed(2);
    });
  }

  Widget _buildUnitSelector(
      String label,
      String groupValue,
      void Function(String?) onChanged,
      ) {
    return Row(
      children: ['C', 'F', 'K'].map((unit) {
        return Expanded(
          child: RadioListTile<String>(
            title: Text(unit),
            value: unit,
            groupValue: groupValue,
            onChanged: onChanged,
          ),
        );
      }).toList(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _controller,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Introduceți temperatura',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16.0),
            const Text('Din:'),
            _buildUnitSelector('Din', _sourceUnit, (value) {
              setState(() {
                _sourceUnit = value!;
              });
            }),
            const SizedBox(height: 8),
            const Text('In:'),
            _buildUnitSelector('In', _targetUnit, (value) {
              setState(() {
                _targetUnit = value!;
              });
            }),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: _convert,
              child: const Text('Convertează'),
            ),
            const SizedBox(height: 16),
            Text(
              'Rezultat: $_result',
              style: const TextStyle(fontSize: 24),
            ),
          ],
        ),
      ),
    );
  }
}
