import 'package:flutter/material.dart';
import 'package:flutter_redux/flutter_redux.dart';
import '../redux/app_state.dart';
import '../redux/actions.dart';

class IncrementPage extends StatelessWidget {
  const IncrementPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Incrementar")),
      body: Center(
        child: StoreConnector<AppState, int>(
          converter: (store) => store.state.counter,
          builder: (context, counter) => Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text("Valor: $counter", style: TextStyle(fontSize: 24)),
              ElevatedButton(
                onPressed: () => StoreProvider.of<AppState>(context).dispatch(IncrementAction()),
                child: Text("➕ Incrementar"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
