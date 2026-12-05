
import 'package:flutter/material.dart';

void main() {
  runApp(const MaterialApp(
    debugShowCheckedModeBanner: false,
    home: TipPage(),
  ));
}

class TipPage extends StatefulWidget {
  const TipPage({super.key});

  @override
  State<TipPage> createState() => _TipPageState();
}

class _TipPageState extends State<TipPage> {
  double bill = 0;
  double tipPercent = 10;
  int people = 1;

  double get tip => bill * tipPercent / 100;

  double get total => bill + tip;

  double get perPerson => total / people;

  double get tipPerPerson => tip / people;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tip Calculator'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Enter Bill Amount',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            TextField(
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Bill Amount',
                prefixText: '₹ ',
                border: OutlineInputBorder(),
              ),
              onChanged: (value) {
                setState(() {
                  bill = double.tryParse(value) ?? 0;
                });
              },
            ),

            const SizedBox(height: 25),

            Text(
              'Tip Percentage: ${tipPercent.round()}%',
              style: const TextStyle(fontSize: 18),
            ),

            Slider(
              value: tipPercent,
              min: 0,
              max: 30,
              divisions: 30,
              label: '${tipPercent.round()}%',
              onChanged: (value) {
                setState(() {
                  tipPercent = value;
                });
              },
            ),

            const SizedBox(height: 15),

            Row(
              children: [
                const Text(
                  'Number of People',
                  style: TextStyle(fontSize: 18),
                ),

                const Spacer(),

                IconButton(
                  onPressed: () {
                    setState(() {
                      if (people > 1) {
                        people--;
                      }
                    });
                  },
                  icon: const Icon(Icons.remove_circle),
                ),

                Text(
                  people.toString(),
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                IconButton(
                  onPressed: () {
                    setState(() {
                      people++;
                    });
                  },
                  icon: const Icon(Icons.add_circle),
                ),
              ],
            ),

            const Divider(height: 30),

            Card(
              color: Colors.blue.shade50,
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Calculation Results',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 15),

                    Text(
                      'Total Tip: ₹${tip.toStringAsFixed(2)}',
                    ),

                    const SizedBox(height: 10),

                    Text(
                      'Tip Per Person: ₹${tipPerPerson.toStringAsFixed(2)}',
                    ),

                    const SizedBox(height: 10),

                    Text(
                      'Total Bill: ₹${total.toStringAsFixed(2)}',
                    ),

                    const Divider(height: 25),

                    Text(
                      'Per Person: ₹${perPerson.toStringAsFixed(2)}',
                      style: const TextStyle(
                        fontSize: 23,
                        fontWeight: FontWeight.bold,
                        color: Colors.blue,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
