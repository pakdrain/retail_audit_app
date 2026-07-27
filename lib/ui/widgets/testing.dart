import 'package:flutter/material.dart';
import 'package:flutter/material.dart';

// void main() {
//   runApp(
//     CashDenominationScreen(),
//   );
// }

class CashDenominationScreen extends StatefulWidget {
  @override
  _CashDenominationScreenState createState() => _CashDenominationScreenState();
}

class _CashDenominationScreenState extends State<CashDenominationScreen> {
  final List<Map<String, dynamic>> denominations = [
    {'denomination': 5000, 'count': 1},
    {'denomination': 1000, 'count': 1},
     {'denomination': 100, 'count': 1},
    {'denomination': 50, 'count': 1},
    {'denomination': 20, 'count': 1},
    {'denomination': 10, 'count': 1},
    {'denomination': 5, 'count': 1},
    {'denomination': 2, 'count': 1},
    {'denomination': 1, 'count': 1},
  ];

  void _updateCount(int index, String value) {
    setState(() {
      denominations[index]['count'] = int.tryParse(value) ?? 0;
    });
  }

  int _calculateTotal(int denomination, int count) {
    return denomination * count;
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.ltr,
      child: Scaffold(
        appBar: AppBar(title: Text('Cash Denomination')),
        body: Material(
          child: SingleChildScrollView(
            child: Table(
              border: TableBorder.all(),
              columnWidths: const {
                0: FlexColumnWidth(2),
                1: FlexColumnWidth(1),
                2: FlexColumnWidth(2),
              },
              children: [
                TableRow(
                  decoration: BoxDecoration(color: Colors.grey[300]),
                  children: const [
                    TableCell(child: Center(child: Text('Denomination'))),
                    TableCell(child: Center(child: Text('Count'))),
                    TableCell(child: Center(child: Text('Total'))),
                  ],
                ),
                ...denominations.asMap().entries.map((entry) {
                  int index = entry.key;
                  var data = entry.value;
                
                  return TableRow(children: [
                    TableCell(
                      child: Center(child: Text(data['denomination'].toString())),
                    ),
                    TableCell(
                      child: TextFormField(
                        initialValue: data['count'].toString().padLeft(2, '0'),
                        textAlign: TextAlign.center,
                        keyboardType: TextInputType.number,
                        onChanged: (value) => _updateCount(index, value),
                      ),
                    ),
                    TableCell(
                      child: Center(
                        child: Text(
                          _calculateTotal(data['denomination'], data['count'])
                              .toString()
                              .padLeft(2, '0'),
                        ),
                      ),
                    ),
                  ]);
                }).toList(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
