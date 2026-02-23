import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Manajemen Alat Musik',
      theme: ThemeData(primarySwatch: Colors.lightBlue),
      home: const InstrumentPage(),
    );
  }
}

class InstrumentPage extends StatefulWidget {
  const InstrumentPage({super.key});
  Color get warna => Colors.lightBlue;

  @override
  State<InstrumentPage> createState() => _InstrumentPageState();
}

class _InstrumentPageState extends State<InstrumentPage> {
  List<Map<String, dynamic>> instruments = [
    {
      "nama": "Gitar Gibson Les Paul",
      "tahun": "1952",
      "pembuat": "Les Paul",
      "deskripsi":
          "Gitar Gibson Les Paul pertama kali diperkenalkan tahun 1952 sebagai gitar listrik solid body yang mampu menghasilkan suara jelas di lingkungan bising."
    }
  ];

  void tambahData() async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const FormPage()),
    );

    if (result != null) {
      setState(() {
        instruments.add(result);
      });
    }
  }

  void editData(int index) async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => FormPage(data: instruments[index]),
      ),
    );

    if (result != null) {
      setState(() {
        instruments[index] = result;
      });
    }
  }

  void hapusData(int index) {
    setState(() {
      instruments.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color.fromARGB(255, 159, 210, 247),
        title: const Text("Manajemen Alat Musik"),
        centerTitle: true,
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: tambahData,
        child: const Icon(Icons.add),
      ),
      body: instruments.isEmpty
          ? const Center(child: Text("Belum ada data"))
          : ListView.builder(
              itemCount: instruments.length,
              itemBuilder: (context, index) {
                final item = instruments[index];
                return Card(
                  color: Color.fromARGB(255, 220, 240, 255),
                  margin: const EdgeInsets.all(10),
                  child: ListTile(
                    iconColor: widget.warna,
                    title: Text(item["nama"]),
                    subtitle: Text(
                        "Tahun: ${item["tahun"]}\nPembuat: ${item["pembuat"]}\nDeskripsi: ${item["deskripsi"]}"),
                    isThreeLine: true,
                    onTap: () => editData(index),
                    trailing: IconButton(
                      icon: const Icon(Icons.delete, color: Colors.redAccent),
                      onPressed: () => hapusData(index),
                    ),
                  ),
                );
              },
            ),
    );
  }
}

class FormPage extends StatefulWidget {
  final Map<String, dynamic>? data;

  const FormPage({super.key, this.data});

  @override
  State<FormPage> createState() => _FormPageState();
}

class _FormPageState extends State<FormPage> {
  final namaC = TextEditingController();
  final tahunC = TextEditingController();
  final pembuatC = TextEditingController();
  final deskripsiC = TextEditingController();

  @override
  void initState() {
    super.initState();

    if (widget.data != null) {
      namaC.text = widget.data!["nama"];
      tahunC.text = widget.data!["tahun"];
      pembuatC.text = widget.data!["pembuat"];
      deskripsiC.text = widget.data!["deskripsi"];
    }
  }

  void simpan() {
    final hasil = {
      "nama": namaC.text,
      "tahun": tahunC.text,
      "pembuat": pembuatC.text,
      "deskripsi": deskripsiC.text,
    };

    Navigator.pop(context, hasil);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color.fromARGB(255, 159, 210, 247),
        title: Text(widget.data == null ? "Tambah Alat Musik" : "Edit Alat Musik"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            TextField(
              controller: namaC,
              decoration: const InputDecoration(labelText: "Nama"),
            ),
            TextField(
              controller: tahunC,
              decoration: const InputDecoration(labelText: "Tahun"),
            ),
            TextField(
              controller: pembuatC,
              decoration: const InputDecoration(labelText: "Pembuat"),
            ),
            TextField(
              controller: deskripsiC,
              maxLines: 3,
              decoration: const InputDecoration(labelText: "Deskripsi"),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: simpan,
              child: const Text("Simpan"),
            )
          ],
        ),
      ),
    );
  }
}