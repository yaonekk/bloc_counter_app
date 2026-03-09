import 'package:bloc_counter_app/bloc/counter_bloc.dart';
import 'package:bloc_counter_app/widgets/buttons_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppbar(),
      body: _buildBody(),
      floatingActionButton: const ButtonsWidget(),
    );
  }

  AppBar _buildAppbar() {
    return AppBar(
      title: Text('Flutter Bloc', style: TextStyle(fontWeight: .bold)),
      centerTitle: true,
    );
  }

  Widget _buildBody() {
    return Center(
      child: Column(
        mainAxisAlignment: .center,
        children: [
          Text('Counter at :', style: TextStyle(fontSize: 18)),
          SizedBox(height: 10),
          BlocBuilder<CounterBloc, CounterState>(
            builder: (context, state) {
              if (state is CounterInitial) {
                return Text(
                  '0',
                  style: TextStyle(
                    color: Colors.blueGrey,
                    fontSize: 30,
                    fontWeight: .bold,
                  ),
                );
              } else if (state is CounterValueChangedState) {
                return Text(
                  state.counter.toString(),
                  style: TextStyle(
                    color: Colors.blueGrey,
                    fontSize: 30,
                    fontWeight: .bold,
                  ),
                );
              } else {
                return const SizedBox();
              }
            },
          ),
        ],
      ),
    );
  }
}
