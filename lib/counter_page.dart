import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:providertask/counter_cubit.dart';
import 'package:providertask/todo.dart';

class CounterPage extends StatelessWidget{
  const CounterPage({super.key});

  @override
  Widget build(BuildContext context){
    return BlocProvider(
      create: (context)=>CounterCubit(0),
      child: ToDo(),
    );
  }
}