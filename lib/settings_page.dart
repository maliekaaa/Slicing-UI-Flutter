import 'package:flutter/material.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  //kondisi switch
  bool switchOn = true;
  //kondisi radio
  String radioPilih = 'terpilih';
  //kondisi checkbox
  bool pilihan1 = true;
  bool pilihan2 = true;
  bool pilihan3 = false;
  //nilai dropdown
  String? nilaiTerpilih;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: const Color.fromARGB(255, 40, 0, 110),
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          color: Colors.white,
          icon: Icon(Icons.arrow_back_ios),
        ),
        title: Text(
          "Setting",
          style: TextStyle(
            fontSize: 25,
            fontWeight: FontWeight.w600,
            color: Colors.white,
          ),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.all(15),
        child: ListView(
          children: [
            Text("Toggle", style: TextStyle(fontWeight: FontWeight.w700)),
            SizedBox(height: 5),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("Cellular data"),
                Switch(
                  activeColor: Colors.pink[100],
                  value: switchOn,
                  onChanged: (bool statusNyala) {
                    setState(() {
                      switchOn = statusNyala;
                    });
                  },
                ),
              ],
            ),
            SizedBox(height: 5),
            Divider(height: 1, color: Colors.grey[350]),
            SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("Wifi"),
                Switch(
                  activeColor: Colors.pink[100],
                  value: switchOn,
                  onChanged: (bool statusNyala) {
                    setState(() {
                      switchOn = statusNyala;
                    });
                  },
                ),
              ],
            ),
            SizedBox(height: 5),
            Divider(height: 1, color: Colors.grey[350]),
            SizedBox(height: 30),
            Text("Single Check", style: TextStyle(fontWeight: FontWeight.w700)),
            SizedBox(height: 5),
            Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text("Allow notifications"),
                    Radio<String>(
                      activeColor: Colors.pink[100],
                      value: 'terpilih',
                      groupValue: radioPilih,
                      onChanged: (String? valueBaru) {
                        setState(() {
                          radioPilih = valueBaru!;
                        });
                      },
                    ),
                  ],
                ),
                SizedBox(height: 5),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text("Turn off notifications"),
                    Radio<String>(
                      activeColor: Colors.pink[100],
                      value: 'tidakTerpilih',
                      groupValue: radioPilih,
                      onChanged: (String? valueBaru) {
                        setState(() {
                          radioPilih = valueBaru!;
                        });
                      },
                    ),
                  ],
                ),
              ],
            ),
            SizedBox(height: 5),
            Divider(height: 1, color: Colors.grey[350]),
            SizedBox(height: 30),
            Text(
              "Mutiple Check",
              style: TextStyle(fontWeight: FontWeight.w700),
            ),
            SizedBox(height: 5),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("Microphone access"),
                Checkbox(
                  activeColor: Colors.pink[100],
                  value: pilihan1,
                  onChanged: (bool? valueBaru) {
                    setState(() {
                      pilihan1 = valueBaru!;
                      debugPrint("Terdapat aksi di checkbox 1");
                    });
                  },
                ),
              ],
            ),
            SizedBox(height: 5),
            Divider(height: 1, color: Colors.grey[350]),
            SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("Location access"),
                Checkbox(
                  activeColor: Colors.pink[100],
                  value: pilihan2,
                  onChanged: (bool? valueBaru) {
                    setState(() {
                      pilihan2 = valueBaru!;
                    });
                  },
                ),
              ],
            ),
            SizedBox(height: 5),
            Divider(height: 1, color: Colors.grey[350]),
            SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("Haptics"),
                Checkbox(
                  activeColor: Colors.pink[100],
                  value: pilihan3,
                  onChanged: (bool? valueBaru) {
                    setState(() {
                      pilihan3 = valueBaru!;
                    });
                  },
                ),
              ],
            ),
            SizedBox(height: 5),
            Divider(height: 1, color: Colors.grey[350]),
            SizedBox(height: 10),

            DropdownButton(
              value: nilaiTerpilih,
              hint: Text("Pilih salah satu"),
              items: [
                DropdownMenuItem(child: Text("Menu 1"), value: 'menu1'),
                DropdownMenuItem(child: Text("Menu 2"), value: 'menu2'),
              ],
              onChanged: (value) {
                setState(() {
                  nilaiTerpilih = value;
                  if (value == 'menu1') {
                    debugPrint("Pilih menu 1");
                  } else {
                    debugPrint("Menu 2 terpilih");
                  }
                });
              },
            ),

            Card(
              margin: EdgeInsets.all(12),
              elevation: 3,
              child: ExpansionTile(
                title: Text("Malika Maharani Khoerulisa"),
                subtitle: Text("Kepala sekolah"),
                childrenPadding: EdgeInsets.all(16),
                children: [
                  // Row(
                  //   children: [
                  //     // Text("Gaji"),
                  //     // Text(":"),
                  //     // Text("50.000.000")
                  //   ],
                  // ),
                  tampilData("Gaji", "20.000.000"),
                  tampilData("Masa kerja", "5 tahun")
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

Widget tampilData(String labelData, String value) {
  return Padding(
    padding: EdgeInsets.all(10),
    child: Row(
      children: [
        SizedBox(width: 100, child: Text(labelData)),
        Expanded(child: Text(value)),
      ],
    ),
  );
}