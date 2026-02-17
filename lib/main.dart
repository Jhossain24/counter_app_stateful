import 'package:flutter/material.dart';

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Stateful Widget',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: CounterWidget(),
    );
  }
}

class CounterWidget extends StatefulWidget {
  @override
  _CounterWidgetState createState() => _CounterWidgetState();
}

class _CounterWidgetState extends State<CounterWidget> {
  // variables
  int _counter = 0;
  int _incrementValue = 1;
  TextEditingController _controller = TextEditingController();  // for Task 3
  String _message = '';
  List<int> _history = [];  // task-6

  void _addToHistory() {
    _history.add(_counter);
    if (_history.length > 3) {
      _history.removeAt(0);
    }
  }

  Color get counterColor {
    if (_counter == 0) return Colors.red;
    if (_counter > 50) return Colors.green;
    return Colors.black;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Stateful Widget'),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Center(
            child: Container(
              color: Colors.blue,
              child: Text(
                '$_counter',
                style: TextStyle(
                  fontSize: 50.0,
                  color: counterColor,  // hint from discord
                ),
              ),
            ),
          ),

          if (_message.isNotEmpty)
            Text(
              _message,
              style: TextStyle(color: Colors.red, fontSize: 16),
            ),

          Text('History: ${_history.join(" ")}'),

          SizedBox(height: 20),

          Padding(
            padding: const EdgeInsets.all(16.0),
            child: TextField(
              controller: _controller,
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                labelText: 'Enter number',
                hintText: 'e.g., 2, 5',
              ),
              keyboardType: TextInputType.number,
              onChanged: (value) {
                setState(() {
                  if (value.isNotEmpty) {
                    _incrementValue = int.parse(value);
                  }
                });
              },
            ),
          ),

          // Slider
          Slider(
            min: 0,
            max: 100,
            value: _counter.toDouble(),
            onChanged: (double value) {
              setState(() {
                _counter = value.toInt();
                _addToHistory();
                _message = '';    // task-5
              });
            },
            activeColor: Colors.blue,
            inactiveColor: Colors.red,
          ),

          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ElevatedButton(
                onPressed: () {
                  setState(() {
                    if (_counter + _incrementValue <= 100) {
                      _counter = _counter + _incrementValue;
                      _addToHistory();
                      _message = '';
                    } else {
                      _message = 'Max limit 100!';
                    }
                  });
                },
                child: Text('Add $_incrementValue'),
              ),
              
              SizedBox(width: 10),
              
              ElevatedButton(
                onPressed: () {
                  setState(() {
                    if (_counter - _incrementValue >= 0) {
                      _counter = _counter - _incrementValue;
                      _addToHistory();
                      _message = '';
                    }
                  });
                },
                child: Text('Subtract $_incrementValue'),
              ),
              
              SizedBox(width: 10),
              
              ElevatedButton(
                onPressed: () {
                  setState(() {
                    _counter = 0;
                    _addToHistory();  // task 3
                    _message = '';
                  });
                },
                child: Text('Reset'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}