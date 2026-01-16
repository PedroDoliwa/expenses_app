

import 'package:expenses/models/transaction.dart';
import 'package:flutter/material.dart';

main() => runApp(ExpensesApp());

class ExpensesApp extends StatelessWidget {
  @override
  Widget build (BuildContext context) {
    return MaterialApp(
     home: MyHomePage(),
    );
  }
}

class MyHomePage extends StatelessWidget {
  final _transactions = [
    Transaction(
      id: 'ti',
      title: "Novo filme",
      value: 510.78,
      date: DateTime.now(),
    ),
    Transaction(
      id: 't2',
      title: "Conta Luz",
      value: 130,
      date: DateTime.now(),
    ),
  ];


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Despesas Pessoais'),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          Container(
            width: double.infinity,
            child: const Card(
              color: Colors.blue,
              elevation: 5,
              child: Text("Gráfico"),
            ),
          ),
          Column(
            children: _transactions.map((tr) {
                return Card(
                  child: Text(tr.title),
                );
              }).toList(),
          )
        ],
      ),
    );
  }
}