import 'package:flutter/material.dart';

class KelasPemograman extends StatefulWidget {
  const KelasPemograman({super.key});
  @override
  State<KelasPemograman> createState() => _KelasPemogramanState();
}

class _KelasPemogramanState extends State<KelasPemograman> {
  final TextEditingController jumlah = TextEditingController();
  int jumlahList = 0;

  @override
  void dispose() {
    jumlah.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 37, 37, 37),
        iconTheme: const IconThemeData(color: Colors.white),
        title: SizedBox(
          height: 40,
          child: TextField(
            controller: jumlah,
            keyboardType: TextInputType.number,
            decoration: InputDecoration(
              hintText: 'Masungka angka yang mau cari',
              hintStyle: TextStyle(color: Colors.white),
              prefixIcon: Icon(
                Icons.search_rounded,
                color: const Color.fromARGB(255, 10, 10, 10),
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(99),
                borderSide: BorderSide.none,
              ),
              filled: true,
              fillColor: Colors.white,
            ),
          ),
        ),
        actions: [
          FloatingActionButton(
            mini: true,
            tooltip: 'Tampilkan data',
            backgroundColor: const Color.fromARGB(255, 216, 216, 216),
            child: const Icon(Icons.add),
            onPressed: () {
              int? jumlahContainer = int.tryParse(jumlah.text);
              if (jumlahContainer == null || jumlahContainer < 1) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Masukan jumlah item yang valid!'),
                    backgroundColor: Color.fromARGB(255, 49, 48, 48),
                  ),
                );
                return;
              }
              setState(() {
                jumlahList = jumlahContainer;
              });
              FocusScope.of(context).unfocus();
            },
          ),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.list, size: 32),
                  Text(
                    'Daftar Item',
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
              Expanded(
                child: ListView.builder(
                  itemCount: jumlahList,
                  itemBuilder: (context, index) {
                    return ListTile(
                      leading: CircleAvatar(
                        backgroundColor: const Color.fromARGB(255, 69, 70, 71),
                        child: Text(
                          '${index + 1}',
                          style: const TextStyle(color: Colors.white),
                        ),
                      ),
                      title: Text('Item ${index + 1}'),
                      subtitle: const Text('Deskrtipsi Item'),
                      trailing: Icon(Icons.chevron_right_rounded),
                      onTap: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              'Data ke: ${index + 1} dari $jumlahList item',
                            ),
                            backgroundColor: const Color.fromARGB(
                              255,
                              46,
                              45,
                              45,
                            ),
                          ),
                        );
                        return;
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
