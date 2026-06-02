import 'package:flutter/material.dart';

class AddTaskScreen extends StatelessWidget {
  const AddTaskScreen({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      body: Padding(

        padding: const EdgeInsets.all(20),

        child: Column(

          crossAxisAlignment:
              CrossAxisAlignment.start,

          children: [

            const SizedBox(height: 45),

            /// TOP BAR
            Row(

              children: [

                IconButton(

                  onPressed: () {

                    Navigator.pop(context);
                  },

                  icon: const Icon(
                    Icons.arrow_back,
                  ),
                ),

                const SizedBox(width: 70),

                const Text(

                  "Add Task",

                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 35),

            /// TASK GROUP BOX
            Container(

              padding: const EdgeInsets.all(20),

              decoration: BoxDecoration(

                color: Colors.white,

                borderRadius:
                    BorderRadius.circular(22),

                boxShadow: [

                  BoxShadow(
                    color: Colors.grey.shade200,
                    blurRadius: 8,
                  ),
                ],
              ),

              child: Row(

                children: [

                  CircleAvatar(
                    backgroundColor:
                        Colors.pink.shade50,

                    child: const Icon(
                      Icons.shopping_bag,
                      color: Colors.pink,
                    ),
                  ),

                  const SizedBox(width: 14),

                  const Column(

                    crossAxisAlignment:
                        CrossAxisAlignment.start,

                    children: [

                      Text(
                        "Task Group",
                        style: TextStyle(
                          color: Colors.grey,
                        ),
                      ),

                      Text(
                        "Work",

                        style: TextStyle(
                          fontSize: 22,
                          fontWeight:
                              FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),

            /// DESCRIPTION BOX
            Container(

              padding: const EdgeInsets.all(20),

              decoration: BoxDecoration(

                color: Colors.white,

                borderRadius:
                    BorderRadius.circular(24),

                boxShadow: [

                  BoxShadow(
                    color: Colors.grey.shade200,
                    blurRadius: 8,
                  ),
                ],
              ),

              child: Column(

                crossAxisAlignment:
                    CrossAxisAlignment.start,

                children: [

                  Text(
                    "Description",

                    style: TextStyle(
                      color: Colors.grey,
                    ),
                  ),

                  SizedBox(height: 18),

                  Text(
                    "This application is designed for super shops. By using this application they can enlist all their products in one place and can deliver.",
                  ),
                ],
              ),
            ),

            const Spacer(),

            /// BUTTON
            SizedBox(

              width: double.infinity,

              height: 60,

              child: ElevatedButton(

                style:
                    ElevatedButton.styleFrom(

                  backgroundColor:
                      Colors.deepPurple,

                  shape:
                      RoundedRectangleBorder(

                    borderRadius:
                        BorderRadius.circular(18),
                  ),
                ),

                onPressed: () {},

                child: const Text(

                  "Add",

                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}