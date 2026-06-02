import 'package:flutter/material.dart';
import 'package:flutter_application_1/Screens_folder/addtask_screen.dart';
import 'package:flutter_application_1/Widget/task_card.dart';

class TaskListScreen extends StatelessWidget {
  const TaskListScreen({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      body: Padding(

        padding: const EdgeInsets.all(20),

        child: Column(

          crossAxisAlignment: CrossAxisAlignment.start,

          children: [

            const SizedBox(height: 50),

            /// TITLE
            const Text(
              "To-Do List",

              style: TextStyle(
                fontSize: 34,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            /// LIST OF TASKS
            Expanded(

              child: ListView(

                children: [

                  TaskCard(
                    id: "01",
                    title: "Market Research",
                    time: "10:00 AM",
                    status: "Done",
                    statusColor: Colors.deepPurple,
                    icon: Icons.shopping_bag,
                  ),

                  TaskCard(
                    id: "02",
                    title: "Competitive Analysis",
                    time: "12:00 PM",
                    status: "In Progress",
                    statusColor: Colors.orange,
                    icon: Icons.shopping_bag,
                  ),

                  TaskCard(
                    id: "03",
                    title: "Create Low-fidelity Wireframe",
                    time: "07:00 PM",
                    status: "To-do",
                    statusColor: Colors.blue,
                    icon: Icons.lock,
                  ),

                  TaskCard(
                    id: "04",
                    title: "How to pitch a Design Sprint",
                    time: "09:00 PM",
                    status: "To-do",
                    statusColor: Colors.blue,
                    icon: Icons.pause,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),

      /// BUTTON
      floatingActionButton: FloatingActionButton(

        backgroundColor: Colors.deepPurple,

        onPressed: () {

          Navigator.push(

            context,

            MaterialPageRoute(
              builder: (context) =>
                  const AddTaskScreen(),
            ),
          );
        },

        child: const Icon(
          Icons.add,
          color: Colors.white,
        ),
      ),
    );
  }
}