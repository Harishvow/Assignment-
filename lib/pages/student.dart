import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';
import 'package:my_app/services/api_service.dart';

class Student extends StatefulWidget {
  const Student({super.key});

  @override
  State<Student> createState() => _StudentState();
}

class _StudentState extends State<Student> {
  List<Map<String, String>> assignments = [];
  String? _selectedFileName;

  @override
  void initState() {
    super.initState();
    loadAssignments();
  }

  Future<void> loadAssignments() async {
    try {
      final data = await ApiService.fetchAssignments();
      setState(() {
        assignments = data;
      });
    } catch (e) {
      print("Error fetching assignments: $e");
    }
  }

  Future<void> _pickFile() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles();

    if (result != null) {
      setState(() {
        _selectedFileName = result.files.single.name;
      });
    } else {
      setState(() {
        _selectedFileName = "No file selected";
      });
    }
  }

  void _openAssignmentModal(Map<String, String> assignment) {
    _selectedFileName = null;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      builder: (context) {
        return Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom,
            left: 20,
            right: 20,
            top: 30,
          ),
          child: SingleChildScrollView(
            child: Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(25),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text("Submit Assignment",
                      style: TextStyle(
                          fontSize: 24, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 20),

                  _buildReadOnlyField("Subject", assignment["title"] ?? ""),
                  const SizedBox(height: 10),
                  _buildReadOnlyField("Deadline", assignment["deadline"] ?? ""),
                  const SizedBox(height: 10),
                  _buildReadOnlyField("Description", assignment["description"] ?? ""),
                  const SizedBox(height: 20),

                  ElevatedButton(
                    onPressed: _pickFile,
                    style: ElevatedButton.styleFrom(backgroundColor: Colors.brown),
                    child: const Text("Pick File", style: TextStyle(color: Colors.white)),
                  ),
                  const SizedBox(height: 10),

                  Text(
                    _selectedFileName ?? "No file selected",
                    style: const TextStyle(color: Colors.black54),
                  ),
                  const SizedBox(height: 20),

                  ElevatedButton(
                    onPressed: () {
                      Navigator.pop(context);
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text("Assignment submitted!"),
                          duration: Duration(seconds: 2),
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blueAccent),
                    child: const Text("Submit", style: TextStyle(color: Colors.black)),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildReadOnlyField(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
        const SizedBox(height: 5),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.grey.shade100,
            border: Border.all(color: Colors.black26),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Text(value, style: const TextStyle(fontSize: 16)),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 210, 246, 246),
      appBar: AppBar(
        title: const Text("Student Dashboard"),
        backgroundColor: Colors.blue,
      ),
      body: assignments.isEmpty
          ? const Center(child: CircularProgressIndicator())
          : ListView.builder(
              itemCount: assignments.length,
              itemBuilder: (context, index) {
                final assignment = assignments[index];
                return Card(
                  margin: const EdgeInsets.all(10),
                  elevation: 4,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                  child: ListTile(
                    title: Text(
                      assignment["title"] ?? "No Title",
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Text(
                      assignment["description"] ?? "No Description",
                    ),
                    onTap: () => _openAssignmentModal(assignment),
                  ),
                );
              },
            ),
    );
  }
}
