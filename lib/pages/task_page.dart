import 'package:flutter/material.dart';
import '../models/task.dart';
import '../widgets/task_item.dart';

class TaskPage extends StatelessWidget {
  // 
  TaskPage({super.key});

  final List<Task> tasks = [
    Task(icon: Icons.check_circle, title: "Tinjauan Proyek A", desc: "Selesaikan dokumen...", priority: "TINGGI", time: "09:00"),
    Task(icon: Icons.folder, title: "Arsip Data Mahasiswa", desc: "Organisir berkas...", priority: "SEDANG", time: "13:30"),
    Task(icon: Icons.person, title: "Rapat Koordinasi", desc: "Diskusi strategi...", priority: "PENTING", time: "15:00"),
    Task(icon: Icons.email, title: "Balas Email Klien", desc: "Konfirmasi jadwal...", priority: "RENDAH", time: "16:45"),
    Task(icon: Icons.shopping_cart, title: "Belanja Kebutuhan", desc: "Kertas, tinta...", priority: "RUTIN", time: "Kemarin"),
    Task(icon: Icons.book, title: "Belajar Flutter", desc: "Latihan UI ListView", priority: "TINGGI", time: "08:00"),
    Task(icon: Icons.code, title: "Ngoding Project", desc: "Kerjakan tugas mobile", priority: "PENTING", time: "10:30"),
    Task(icon: Icons.group, title: "Meeting Tim", desc: "Diskusi progress", priority: "SEDANG", time: "11:00"),
    Task(icon: Icons.design_services, title: "Desain UI", desc: "Perbaiki tampilan app", priority: "RENDAH", time: "14:00"),
    Task(icon: Icons.video_call, title: "Zoom Class", desc: "Kuliah online", priority: "TINGGI", time: "16:00"),
    Task(icon: Icons.fitness_center, title: "Olahraga", desc: "Jaga kesehatan", priority: "RUTIN", time: "17:30"),
    Task(icon: Icons.movie, title: "Nonton Film", desc: "Refreshing", priority: "RENDAH", time: "20:00"),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfff5f6fa),

      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text("Daftar Tugas",
            style: TextStyle(color: Colors.black)),
        leading: const Icon(Icons.menu, color: Colors.black),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 12),
            child: CircleAvatar(
              backgroundImage:
                  NetworkImage(""),
            ),
          )
        ],
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("SELAMAT DATANG,", style: TextStyle(color: Colors.blue)),
            const SizedBox(height: 5),
            const Text(
              "Segera kerjakan tugas anda.",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 15),

            Expanded(
              child: ListView.builder(
                itemCount: tasks.length,
                itemBuilder: (context, index) {
                  return TaskItem(task: tasks[index]);
                },
              ),
            ),
          ],
        ),
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        backgroundColor: Colors.blue,
        child: const Icon(Icons.add, color: Colors.white),
      ),

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 2,
        selectedItemColor: Colors.blue,
        unselectedItemColor: Colors.grey,
        backgroundColor: Colors.white,
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.message), label: "Messages"),
          BottomNavigationBarItem(icon: Icon(Icons.check), label: "Task"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
        ],
      ),
    );
  }
}