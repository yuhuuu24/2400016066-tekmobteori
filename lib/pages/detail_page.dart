import 'package:flutter/material.dart';

import '../models/task.dart';

class DetailPage
    extends StatefulWidget {

  final Task task;

  const DetailPage({

    super.key,

    required this.task,
  });

  @override
  State<DetailPage> createState() =>
      _DetailPageState();
}

class _DetailPageState
    extends State<DetailPage> {

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title:
            const Text(
          "Detail Tugas",
        ),
      ),

      body: Padding(

        padding:
            const EdgeInsets.all(20),

        child: Card(

          elevation: 8,

          shape:
              RoundedRectangleBorder(

            borderRadius:
                BorderRadius.circular(
                    30),
          ),

          child: Padding(

            padding:
                const EdgeInsets.all(
                    25),

            child: Column(

              crossAxisAlignment:
                  CrossAxisAlignment
                      .start,

              children: [

                Text(

                  widget.task.title,

                  style:
                      const TextStyle(

                    fontSize: 28,

                    fontWeight:
                        FontWeight.bold,
                  ),
                ),

                const SizedBox(
                    height: 25),

                Row(

                  children: [

                    const Icon(

                      Icons.calendar_today,

                      color:
                          Colors.red,
                    ),

                    const SizedBox(
                        width: 10),

                    Text(
                      widget.task.deadline,
                    ),
                  ],
                ),

                const SizedBox(
                    height: 25),

                const Text(

                  "Deskripsi",

                  style: TextStyle(

                    fontSize: 20,

                    fontWeight:
                        FontWeight.bold,
                  ),
                ),

                const SizedBox(
                    height: 10),

                Text(

                  widget.task.description,

                  style:
                      const TextStyle(
                    fontSize: 16,
                  ),
                ),

                const SizedBox(
                    height: 30),

                Container(

                  padding:
                      const EdgeInsets.all(
                          15),

                  decoration:
                      BoxDecoration(

                    color:
                        Colors.brown
                            .shade100,

                    borderRadius:
                        BorderRadius.circular(
                            20),
                  ),

                  child: Row(

                    mainAxisAlignment:
                        MainAxisAlignment
                            .spaceBetween,

                    children: [

                      Text(

                        widget.task.isDone
                            ? "Tugas Selesai"
                            : "Belum Selesai",

                        style:
                            const TextStyle(

                          fontSize: 18,

                          fontWeight:
                              FontWeight.bold,
                        ),
                      ),

                      Switch(

                        value:
                            widget.task
                                .isDone,

                        onChanged:
                            (value) {

                          setState(() {

                            widget.task
                                    .isDone =
                                value;
                          });
                        },
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}