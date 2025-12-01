import 'package:flutter/material.dart';

class FormMahasiswaPage extends StatefulWidget {
  const FormMahasiswaPage({super.key});

  @override
  State<FormMahasiswaPage> createState() => _FormMahasiswaPageState();
}

class _FormMahasiswaPageState extends State<FormMahasiswaPage> {
  final _formKey = GlobalKey<FormState>();
  int stepIndex = 0;

  // Controllers
  final namaController = TextEditingController();
  final emailController = TextEditingController();
  final hpController = TextEditingController();

  // Dropdown
  String? jurusan;
  final listJurusan = [
    "Informatika",
    "Sistem Informasi",
    "Teknik Komputer",
    "Manajemen",
    "Akuntansi",
  ];

  // Slider
  double semester = 1;

  // Hobi
  bool membaca = false;
  bool musik = false;
  bool olahraga = false;

  bool get isHobiValid => membaca || musik || olahraga;

  // Persetujuan
  bool agree = false;

  InputDecoration inputStyle(String label) => InputDecoration(
        labelText: label,
        floatingLabelBehavior: FloatingLabelBehavior.auto,
        filled: true,
        fillColor: Colors.grey.shade100,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade200,
      appBar: AppBar(
        title: const Text(
          "Form Mahasiswa",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: Form(
        key: _formKey,
        child: Stepper(
          margin: const EdgeInsets.all(16),
          elevation: 3,
          type: StepperType.vertical,
          currentStep: stepIndex,
          onStepCancel: stepIndex == 0
              ? null
              : () => setState(() => stepIndex--),
          onStepContinue: () {
            if (stepIndex == 0) {
              if (_formKey.currentState!.validate()) {
                setState(() => stepIndex++);
              }
            } else if (stepIndex == 1) {
              if (jurusan == null) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text("Jurusan wajib dipilih"),
                    behavior: SnackBarBehavior.floating,
                  ),
                );
                return;
              }
              setState(() => stepIndex++);
            } else if (stepIndex == 2) {
              if (!isHobiValid) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text("Pilih minimal satu hobi"),
                    behavior: SnackBarBehavior.floating,
                  ),
                );
                return;
              }
              if (!agree) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text("Setujui syarat dan ketentuan"),
                    behavior: SnackBarBehavior.floating,
                  ),
                );
                return;
              }

              // =============================
              // POP-UP MODERN (SUCCESS DIALOG)
              // =============================
              showDialog(
                context: context,
                barrierDismissible: false,
                builder: (_) => Dialog(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        // Icon Sukses
                        Container(
                          decoration: BoxDecoration(
                            color: Colors.green.withOpacity(0.15),
                            shape: BoxShape.circle,
                          ),
                          padding: const EdgeInsets.all(20),
                          child: const Icon(
                            Icons.check_circle,
                            color: Colors.green,
                            size: 60,
                          ),
                        ),
                        const SizedBox(height: 20),

                        const Text(
                          "Data Tersimpan!",
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 10),
                        const Text(
                          "Berikut data mahasiswa yang berhasil dikirim:",
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 20),

                        // CARD DATA
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: Colors.grey.shade100,
                            borderRadius: BorderRadius.circular(15),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text("Nama      : ${namaController.text}"),
                              Text("Email     : ${emailController.text}"),
                              Text("Nomor HP  : ${hpController.text}"),
                              Text("Jurusan   : $jurusan"),
                              Text("Semester  : ${semester.toInt()}"),
                              Text("Hobi      : "
                                  "${membaca ? 'Membaca ' : ''}"
                                  "${musik ? 'Musik ' : ''}"
                                  "${olahraga ? 'Olahraga ' : ''}"),
                              Text("Setuju    : ${agree ? 'Ya' : 'Tidak'}"),
                            ],
                          ),
                        ),

                        const SizedBox(height: 25),

                        // Tombol OK
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            onPressed: () => Navigator.pop(context),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.green,
                              foregroundColor: Colors.white,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                              padding: const EdgeInsets.symmetric(vertical: 14),
                            ),
                            child: const Text(
                              "OK",
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            }
          },
          controlsBuilder: (context, details) {
            return Padding(
              padding: const EdgeInsets.only(top: 12),
              child: Row(
                children: [
                  if (details.stepIndex > 0)
                    OutlinedButton(
                      onPressed: details.onStepCancel,
                      style: OutlinedButton.styleFrom(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: const Text("Kembali"),
                    ),
                  const SizedBox(width: 12),
                  ElevatedButton(
                    onPressed: details.onStepContinue,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: Text(stepIndex == 2 ? "Submit" : "Lanjut"),
                  ),
                ],
              ),
            );
          },
          steps: [
            // STEP 1 ===============================
            Step(
              title: const Text("Data Pribadi"),
              isActive: stepIndex >= 0,
              content: Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  children: [
                    TextFormField(
                      controller: namaController,
                      decoration: inputStyle("Nama"),
                      validator: (v) =>
                          v == null || v.isEmpty ? "Nama wajib diisi" : null,
                    ),
                    const SizedBox(height: 12),
                    TextFormField(
                      controller: emailController,
                      decoration: inputStyle("Email"),
                      validator: (v) {
                        if (v == null || v.isEmpty) return "Email wajib diisi";
                        if (!v.contains("@")) return "Format email salah";
                        return null;
                      },
                    ),
                    const SizedBox(height: 12),
                    TextFormField(
                      controller: hpController,
                      decoration: inputStyle("Nomor HP"),
                      validator: (v) {
                        if (v == null || v.isEmpty) {
                          return "Nomor HP wajib diisi";
                        }
                        if (int.tryParse(v) == null) {
                          return "Nomor HP harus angka";
                        }
                        return null;
                      },
                    ),
                  ],
                ),
              ),
            ),

            // STEP 2 ===============================
            Step(
              title: const Text("Data Akademik"),
              isActive: stepIndex >= 1,
              content: Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    DropdownButtonFormField(
                      value: jurusan,
                      decoration: inputStyle("Jurusan"),
                      items: listJurusan
                          .map((item) => DropdownMenuItem(
                                value: item,
                                child: Text(item),
                              ))
                          .toList(),
                      onChanged: (value) => setState(() => jurusan = value),
                    ),
                    const SizedBox(height: 20),
                    Text(
                      "Semester: ${semester.toInt()}",
                      style: const TextStyle(fontSize: 16),
                    ),
                    Slider(
                      min: 1,
                      max: 8,
                      divisions: 7,
                      activeColor: Colors.blue,
                      value: semester,
                      onChanged: (v) => setState(() => semester = v),
                    ),
                  ],
                ),
              ),
            ),

            // STEP 3 ===============================
            Step(
              title: const Text("Hobi & Persetujuan"),
              isActive: stepIndex >= 2,
              content: Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  children: [
                    CheckboxListTile(
                      title: const Text("Membaca"),
                      value: membaca,
                      onChanged: (v) => setState(() => membaca = v!),
                    ),
                    CheckboxListTile(
                      title: const Text("Musik"),
                      value: musik,
                      onChanged: (v) => setState(() => musik = v!),
                    ),
                    CheckboxListTile(
                      title: const Text("Olahraga"),
                      value: olahraga,
                      onChanged: (v) => setState(() => olahraga = v!),
                    ),
                    const SizedBox(height: 12),
                    SwitchListTile(
                      title: const Text(
                        "Saya setuju dengan syarat & ketentuan",
                      ),
                      value: agree,
                      onChanged: (v) => setState(() => agree = v),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
