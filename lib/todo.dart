import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:providertask/counter_cubit.dart';

class ToDo extends StatefulWidget {
  const ToDo({super.key});

  @override
  State<ToDo> createState() => _CreateToDoState();
}

class _CreateToDoState extends State<ToDo> {
  final List<Map<String, dynamic>> _todos = [
    {'label': 'Buy groceries', 'done': false},
    {'label': 'Walk the dog', 'done': true},
    {'label': 'Write Flutter code', 'done': false},
  ];

  @override
  Widget build(BuildContext context) {
      return Scaffold(
        appBar: AppBar(
          backgroundColor: const Color(0xff083D77),
          centerTitle: true,
          title: const Text(
            "To Do List",
            style: TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        body: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                padding: EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Color(0xffF4D35E),
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(20),
                    bottomRight:Radius.circular(20), 
                  ),
                ),
                child:Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(children: [
                      Padding(padding: EdgeInsets.all(10)),
                      Text("Tasks Completed", style:TextStyle(color:Colors.white, fontSize:18, fontWeight:FontWeight.w300)),
                      BlocBuilder <CounterCubit,int>(
                        builder:(context,state){
                          return Center(child: Text(state.toString(),)
                          );
                        }
                      )
                    ],
                    ),

                    Column(children: [
                      Padding(padding: EdgeInsets.all(10)),
                      Text("Pending Tasks", style:TextStyle(color:Colors.white, fontSize:18, fontWeight:FontWeight.w300)),
                      BlocBuilder <CounterCubit,int>(
                        builder:(context,state){
                          return Center(child: Text(state.toString(),)
                          );
                        }
                      )
                    ],
                    ),
                ],
                )
              ),
              for (int i = 0; i < _todos.length; i++)
                _buildListItem(
                  label: _todos[i]['label'] as String,
                  taskIsDone: _todos[i]['done'] as bool,
                  onChanged: (value) {
                    setState(() {
                      _todos[i]['done'] = value;
                    });
                    final cubit = context.read<CounterCubit>();
                    value ? cubit.increment() : cubit.decrement();
                  },
                ),
            ],
          ),
        ),
      );
  }

  Widget _buildListItem({
  required String label,
  required bool taskIsDone,
  required ValueChanged<bool> onChanged,
}) {
  return Container(
    margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
    padding: const EdgeInsets.all(5),
    decoration: BoxDecoration(
      color: const Color(0xffDA4167),
      borderRadius: BorderRadius.circular(30),
    ),
    child: Row(
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 12),
          child: Text(
            label,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.normal,
            ),
          ),
        ),
        const Spacer(),
        Checkbox(
          checkColor: Colors.white,
          activeColor: const Color(0xff083D77),
          value: taskIsDone,
          onChanged: (bool? value) {
            if (value != null) onChanged(value);
          },
        ),
      ],
    ),
  );
}
}