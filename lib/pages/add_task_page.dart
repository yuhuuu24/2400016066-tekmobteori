import 'package:flutter/material.dart';

import '../models/task.dart';

class AddTaskPage
    extends StatefulWidget {

  const AddTaskPage({
    super.key,
  });

  @override
  State<AddTaskPage> createState() =>
      _AddTaskPageState();
}

class _AddTaskPageState
    extends State<AddTaskPage> {

  final _formKey =
      GlobalKey<FormState>();

  final titleController =
      TextEditingController();

  final descController =
      TextEditingController();

  final deadlineController =
      TextEditingController();

  void saveTask() {

    if (_formKey.currentState!
        .validate()) {

      final task = Task(

        title:
            titleController.text,

        description:
            descController.text,

        deadline:
            deadlineController.text,
      );

      Navigator.pop(
        context,
        task,
      );
    }
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title:
            const Text(
          "Tambah Tugas",
        ),
      ),

      body: Padding(

        padding:
            const EdgeInsets.all(20),

        child: Form(

          key: _formKey,

          child: Column(

            children: [

              TextFormField(

                controller:
                    titleController,

                decoration:
                    InputDecoration(

                  labelText:
                      "Judul Tugas",

                  filled: true,

                  fillColor:
                      Colors.white,

                  border:
                      OutlineInputBorder(

                    borderRadius:
                        BorderRadius.circular(
                            20),

                    borderSide:
                        BorderSide.none,
                  ),
                ),

                validator:
                    (value) {

                  if (value ==
                          null ||
                      value
                          .isEmpty) {

                    return
                        "Judul wajib diisi";
                  }

                  return null;
                },
              ),

              const SizedBox(
                  height: 20),

              TextFormField(

                controller:
                    descController,

                maxLines: 4,

                decoration:
                    InputDecoration(

                  labelText:
                      "Deskripsi",

                  filled: true,

                  fillColor:
                      Colors.white,

                  border:
                      OutlineInputBorder(

                    borderRadius:
                        BorderRadius.circular(
                            20),

                    borderSide:
                        BorderSide.none,
                  ),
                ),

                validator:
                    (value) {

                  if (value ==
                          null ||
                      value
                          .isEmpty) {

                    return
                        "Deskripsi wajib diisi";
                  }

                  return null;
                },
              ),

              const SizedBox(
                  height: 20),

              TextFormField(

                controller:
                    deadlineController,

                decoration:
                    InputDecoration(

                  labelText:
                      "Deadline",

                  filled: true,

                  fillColor:
                      Colors.white,

                  border:
                      OutlineInputBorder(

                    borderRadius:
                        BorderRadius.circular(
                            20),

                    borderSide:
                        BorderSide.none,
                  ),
                ),

                validator:
                    (value) {

                  if (value ==
                          null ||
                      value
                          .isEmpty) {

                    return
                        "Deadline wajib diisi";
                  }

                  return null;
                },
              ),

              const SizedBox(
                  height: 30),

              SizedBox(

                width:
                    double.infinity,

                child:
                    ElevatedButton(

                  style:
                      ElevatedButton.styleFrom(

                    backgroundColor:
                        const Color(
                            0xff8D6E63),

                    foregroundColor:
                        Colors.white,

                    padding:
                        const EdgeInsets
                            .all(
                                16),
                  ),

                  onPressed:
                      saveTask,

                  child:
                      const Text(
                    "Simpan Tugas",
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}