import 'package:flutter/material.dart';
import 'package:flutter_redux/flutter_redux.dart';
import 'package:redux_counter_app/redux/actions.dart';
import '../redux/app_state.dart';
import 'increment_page.dart';
import 'decrement_page.dart';
import 'counter_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Redux Counter Example")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            StoreConnector<AppState, int>(
              converter: (store) => store.state.counter,
              builder: (context, counter) => Text(
                "Contador: $counter",
                style: TextStyle(fontSize: 24),
              ),
            ),
            ElevatedButton(
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => IncrementPage()),
              ),
              child: Text("Ir a Incrementar"),
            ),
            SizedBox(height: 10),
            ElevatedButton(
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => DecrementPage()),
              ),
              child: Text("Ir a Decrementar"),
            ),
            SizedBox(height: 10),
            ElevatedButton(
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => CounterPage()),
              ),
              child: Text("Ir a Ver Contador"),
            ),
            SizedBox(height: 10),
            ElevatedButton(
              onPressed: () => {
                StoreProvider.of<AppState>(context).dispatch(ResetAction()),
              },
              child: Text("Resetear Contador"),
            ),
          ],
        ),
      ),
    );
  }
}
