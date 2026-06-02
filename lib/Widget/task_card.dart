import 'package:flutter/material.dart';

class TaskCard extends StatelessWidget {

  final String id;
  final String title;
  final String time;
  final String status;
  final Color statusColor;
  final IconData icon;

  const TaskCard({
    super.key,

    required this.id,
    required this.title,
    required this.time,
    required this.status,
    required this.statusColor,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {

    return Container(

      margin: const EdgeInsets.only(bottom: 18),

      padding: const EdgeInsets.all(20),

      decoration: BoxDecoration(

        color: Colors.white,

        borderRadius: BorderRadius.circular(24),

        boxShadow: [

          BoxShadow(
            color: Colors.grey.shade200,
            blurRadius: 10,
          ),
        ],
      ),

      child: Column(

        crossAxisAlignment: CrossAxisAlignment.start,

        children: [

          Row(

            mainAxisAlignment:
                MainAxisAlignment.spaceBetween,

            children: [

              Text(
                "ID: $id",
                style: const TextStyle(
                  color: Colors.grey,
                ),
              ),

              CircleAvatar(

                radius: 16,

                backgroundColor:
                    Colors.pink.shade50,

                child: Icon(
                  icon,
                  color: Colors.pink,
                  size: 18,
                ),
              ),
            ],
          ),

          const SizedBox(height: 12),

          Text(

            title,

            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 16),

          Row(

            mainAxisAlignment:
                MainAxisAlignment.spaceBetween,

            children: [

              Row(

                children: [

                  const Icon(
                    Icons.access_time,
                    color: Colors.deepPurple,
                    size: 18,
                  ),

                  const SizedBox(width: 6),

                  Text(
                    time,
                    style: const TextStyle(
                      color: Colors.deepPurple,
                    ),
                  ),
                ],
              ),

              Container(

                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),

                decoration: BoxDecoration(

                  color:
                      statusColor.withOpacity(.15),

                  borderRadius:
                      BorderRadius.circular(20),
                ),

                child: Text(

                  status,

                  style: TextStyle(
                    color: statusColor,
                    fontWeight:
                        FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}