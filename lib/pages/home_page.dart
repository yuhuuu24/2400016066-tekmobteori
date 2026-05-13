import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/task.dart';
import 'add_task_page.dart';
import 'detail_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() =>
      _HomePageState();
}

class _HomePageState
    extends State<HomePage> {

  List<Task> tasks = [];

  final TextEditingController
      searchController =
      TextEditingController();

  @override
  void initState() {

    super.initState();

    loadTasks();
  }

  // LOAD DATA

  Future loadTasks() async {

    final prefs =
        await SharedPreferences
            .getInstance();

    final data =
        prefs.getStringList('tasks');

    // JIKA ADA DATA TERSIMPAN

    if (data != null &&
        data.isNotEmpty) {

      setState(() {

        tasks = data.map((item) {

          return Task.fromJson(
            jsonDecode(item),
          );

        }).toList();
      });

    } else {

      // DATA AWAL

      tasks = [

        Task(
          title:
              "Arsitektur Enterprise",

          description:
              "Membuat matriks CU dan ERD",

          deadline:
              "20 Mei 2026",
        ),

        Task(
          title:
              "Jaringan Komputer",

          description:
              "Membuat topologi jaringan",

          deadline:
              "22 Mei 2026",
        ),

        Task(
          title:
              "Teknologi Mobile",

          description:
              "Membuat aplikasi Reminder Tugas",

          deadline:
              "25 Mei 2026",
        ),

        Task(
          title:
              "Keamanan Informasi",

          description:
              "Eksploitasi file viewer untuk membaca file sensitif",

          deadline:
              "27 Mei 2026",
        ),

        Task(
          title:
              "Riset dan Desain UX",

          description:
              "Membuat desain Figma aplikasi edukasi",

          deadline:
              "30 Mei 2026",
        ),

        Task(
          title:
              "Pemrograman Web",

          description:
              "Membuat landing page responsif",

          deadline:
              "1 Juni 2026",
        ),
      ];

      saveTasks();
    }
  }

  // SAVE DATA

  Future saveTasks() async {

    final prefs =
        await SharedPreferences
            .getInstance();

    List<String> data =
        tasks.map((task) {

      return jsonEncode(
        task.toJson(),
      );

    }).toList();

    prefs.setStringList(
      'tasks',
      data,
    );
  }

  @override
  Widget build(BuildContext context) {

    List<Task> filteredTasks =
        tasks.where((task) {

      return task.title
          .toLowerCase()
          .contains(
            searchController.text
                .toLowerCase(),
          );

    }).toList();

    return Scaffold(

      appBar: AppBar(

        title:
            const Text(
          "Reminder Tugas",
        ),
      ),

      body: Padding(

        padding:
            const EdgeInsets.all(18),

        child: Column(

          children: [

            // HEADER

            Container(

              width:
                  double.infinity,

              padding:
                  const EdgeInsets.all(
                      25),

              decoration:
                  BoxDecoration(

                gradient:
                    const LinearGradient(

                  colors: [

                    Color(0xff6D4C41),
                    Color(0xffA1887F),
                  ],
                ),

                borderRadius:
                    BorderRadius.circular(
                        30),
              ),

              child: const Column(

                crossAxisAlignment:
                    CrossAxisAlignment
                        .start,

                children: [

                  Text(

                    "Halo Livy 👋",

                    style: TextStyle(

                      color:
                          Colors.white,

                      fontSize: 28,

                      fontWeight:
                          FontWeight.bold,
                    ),
                  ),

                  SizedBox(height: 10),

                  Text(

                    "Yuk selesaikan tugas hari ini 🔥",

                    style: TextStyle(

                      color:
                          Colors.white70,

                      fontSize: 16,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // SEARCH

            Container(

              decoration:
                  BoxDecoration(

                color: Colors.white,

                borderRadius:
                    BorderRadius.circular(
                        20),

                boxShadow: const [

                  BoxShadow(

                    color:
                        Colors.black12,

                    blurRadius: 10,

                    offset:
                        Offset(0, 5),
                  ),
                ],
              ),

              child: TextField(

                controller:
                    searchController,

                decoration:
                    const InputDecoration(

                  hintText:
                      "Cari tugas...",

                  prefixIcon:
                      Icon(

                    Icons.search,

                    color:
                        Color(0xff6D4C41),
                  ),

                  border:
                      InputBorder.none,

                  contentPadding:
                      EdgeInsets.all(
                          18),
                ),

                onChanged: (_) {

                  setState(() {});
                },
              ),
            ),

            const SizedBox(height: 20),

            // LIST TUGAS

            Expanded(

              child:
                  ListView.builder(

                itemCount:
                    filteredTasks.length,

                itemBuilder:
                    (context, index) {

                  final task =
                      filteredTasks[index];

                  return Dismissible(

                    key:
                        Key(task.title),

                    direction:
                        DismissDirection
                            .endToStart,

                    background:
                        Container(

                      alignment:
                          Alignment
                              .centerRight,

                      padding:
                          const EdgeInsets
                              .only(
                        right: 25,
                      ),

                      margin:
                          const EdgeInsets
                              .only(
                        bottom: 15,
                      ),

                      decoration:
                          BoxDecoration(

                        color:
                            Colors.red,

                        borderRadius:
                            BorderRadius.circular(
                                25),
                      ),

                      child:
                          const Icon(

                        Icons.delete,

                        color:
                            Colors.white,

                        size: 30,
                      ),
                    ),

                    onDismissed:
                        (direction) {

                      setState(() {

                        tasks.remove(
                            task);
                      });

                      saveTasks();

                      ScaffoldMessenger.of(
                              context)
                          .showSnackBar(

                        SnackBar(

                          content: Text(
                            "${task.title} dihapus",
                          ),
                        ),
                      );
                    },

                    child:
                        GestureDetector(

                      onTap:
                          () async {

                        await Navigator
                            .push(

                          context,

                          MaterialPageRoute(
                            builder: (_) =>
                                DetailPage(
                              task: task,
                            ),
                          ),
                        );

                        saveTasks();

                        setState(() {});
                      },

                      child:
                          Container(

                        margin:
                            const EdgeInsets
                                .only(
                          bottom: 15,
                        ),

                        child:
                            Card(

                          elevation: 5,

                          shape:
                              RoundedRectangleBorder(

                            borderRadius:
                                BorderRadius.circular(
                                    25),
                          ),

                          child:
                              Padding(

                            padding:
                                const EdgeInsets
                                    .all(
                                        18),

                            child: Row(

                              children: [

                                CircleAvatar(

                                  radius:
                                      28,

                                  backgroundColor:
                                      task.isDone
                                          ? Colors.green
                                          : const Color(
                                              0xff6D4C41),

                                  child:
                                      Icon(

                                    task.isDone
                                        ? Icons.check
                                        : Icons.assignment,

                                    color:
                                        Colors.white,
                                  ),
                                ),

                                const SizedBox(
                                    width:
                                        15),

                                Expanded(

                                  child:
                                      Column(

                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,

                                    children: [

                                      Text(

                                        task.title,

                                        style:
                                            const TextStyle(

                                          fontSize:
                                              18,

                                          fontWeight:
                                              FontWeight.bold,
                                        ),
                                      ),

                                      const SizedBox(
                                          height:
                                              6),

                                      Text(
                                        task.description,
                                      ),

                                      const SizedBox(
                                          height:
                                              10),

                                      Row(

                                        children: [

                                          const Icon(

                                            Icons.calendar_today,

                                            size:
                                                16,

                                            color:
                                                Colors.red,
                                          ),

                                          const SizedBox(
                                              width:
                                                  5),

                                          Text(
                                            task.deadline,
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),

                                const Icon(
                                  Icons.arrow_forward_ios,
                                  size: 18,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),

      floatingActionButton:
          FloatingActionButton.extended(

        onPressed:
            () async {

          final newTask =
              await Navigator.push(

            context,

            MaterialPageRoute(
              builder: (_) =>
                  const AddTaskPage(),
            ),
          );

          if (newTask != null) {

            setState(() {

              tasks.add(newTask);
            });

            saveTasks();
          }
        },

        icon:
            const Icon(Icons.add),

        label:
            const Text(
          "Tambah Tugas",
        ),
      ),
    );
  }
}