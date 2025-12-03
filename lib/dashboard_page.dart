import 'package:flutter/material.dart';
import 'package:pertemuan01/api_service.dart';
import 'package:pertemuan01/delivery_task_model.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  // ... di dalam build method DashboardPage
  //1. membuat instance ApiService
  final ApiService apiService = ApiService();
  //2. buat variable untuk menampung hasil dari future 
  late Future<List<DeliveryTask>> deliveryTasksFuture;

  @override
  void initState() {
    super.initState();
    //3. panggil api dan simpan future-nya ke variable
    deliveryTasksFuture = apiService.fetchDeliveryTasks();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Dashboard Pengiriman'),
        backgroundColor: Colors.blueAccent,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              // Aksi saat ikon notifikasi ditekan
              Navigator.pop(context);
            },
          ),
        ],
      ),
      body: FutureBuilder<List<DeliveryTask>>(
        future: deliveryTasksFuture, //4. gunakan future dari state
        builder: (context, snapshot) {
          //kondisi 1 : Saat sedang memuat data
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());

          //kondisi 2 : Jika terjadi error
          } else if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));

          //kondisi 3 : Jika data berhasil dimuat dan data tidak kosong  
          } else if (snapshot.hasData && snapshot.data!.isNotEmpty) {
            final tasks = snapshot.data!;
            //panggil ListView.builder disini
            return ListView.builder(
              itemCount: tasks.length,
              itemBuilder: (context, index) {
                final task = tasks[index];
                return Card(
                  margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  child: ListTile(
                    // Leading: Icon paket
                    leading: Icon(
                      Icons.local_shipping,
                      color: Colors.blueAccent,
                    ),
                    // Title: Nomor Resi
                    title: Text(task.resi),
                    // Subtitle: Nama Penerima
                    subtitle: Text(task.penerima),
                    // Trailing: Status pengiriman berwarna biru
                    trailing: Text(
                      task.isDelivered ? 'Terkirim' : 'Proses',
                      style: TextStyle(
                        color: task.isDelivered ? Colors.green : Colors.blue,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                );
              },
            );

          //kondisi 4 : Jika data kosong
          } else {
            return const Center(child: Text('Tidak ada data pengiriman'));
          }
        },
      ),
    );
  }
}