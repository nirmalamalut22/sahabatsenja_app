import 'package:flutter/material.dart';
import 'models.dart';
import 'data_service.dart';

class MedicinePage extends StatefulWidget {
  const MedicinePage({super.key});

  @override
  State<MedicinePage> createState() => _MedicinePageState();
}

class _MedicinePageState extends State<MedicinePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showAddMedicineDialog(context),
        backgroundColor: const Color(0xFF8B4513),
        foregroundColor: Colors.white,
        child: const Icon(Icons.add),
      ),
      body: Column(
        children: [
          // Header
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.shade300,
                  blurRadius: 4,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Jadwal Pemberian Obat',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF5D4037),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Kelola ${DataService.medicines.length} jadwal pemberian obat',
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.grey.shade600,
                  ),
                ),
              ],
            ),
          ),

          // Statistics
          Container(
            padding: const EdgeInsets.all(16),
            color: const Color(0xFFFAF0E6),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildStatItem(
                  'Belum Diberikan',
                  DataService.medicines.where((m) => !m.given).length.toString(),
                  Colors.orange,
                ),
                _buildStatItem(
                  'Sudah Diberikan',
                  DataService.medicines.where((m) => m.given).length.toString(),
                  Colors.green,
                ),
                _buildStatItem(
                  'Total Obat',
                  DataService.medicines.length.toString(),
                  const Color(0xFF8B4513),
                ),
              ],
            ),
          ),

          // Medicine List
          Expanded(
            child: DataService.medicines.isEmpty
                ? const Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.medication, size: 80, color: Colors.grey),
                        SizedBox(height: 16),
                        Text(
                          'Belum ada jadwal obat',
                          style: TextStyle(fontSize: 18, color: Colors.grey),
                        ),
                      ],
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: DataService.medicines.length,
                    itemBuilder: (context, index) {
                      final medicine = DataService.medicines[index];
                      return _buildMedicineCard(medicine, index);
                    },
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatItem(String title, String value, Color color) {
    return Column(
      children: [
        Container(
          width: 60,
          height: 60,
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            shape: BoxShape.circle,
            border: Border.all(color: color.withOpacity(0.3)),
          ),
          child: Center(
            child: Text(
              value,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
          ),
        ),
        const SizedBox(height: 4),
        Text(
          title,
          style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }

  Widget _buildMedicineCard(Medicine medicine, int index) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.all(16),
        leading: Container(
          width: 50,
          height: 50,
          decoration: BoxDecoration(
            color: medicine.given 
                ? Colors.green.withOpacity(0.1) 
                : Colors.orange.withOpacity(0.1),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(
            Icons.medication,
            color: medicine.given ? Colors.green : Colors.orange,
            size: 28,
          ),
        ),
        title: Text(
          medicine.name,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            decoration: medicine.given ? TextDecoration.lineThrough : TextDecoration.none,
            color: medicine.given ? Colors.grey : const Color(0xFF5D4037),
          ),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 4),
            Text('Pasien: ${medicine.patientName}'),
            Text('Waktu: ${medicine.time}'),
            Text('Dosis: ${medicine.dosage} • ${medicine.frequency}'),
            const SizedBox(height: 4),
            if (medicine.given)
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: Colors.green.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(4),
                ),
                child: const Text(
                  '✅ Sudah diberikan',
                  style: TextStyle(
                    color: Colors.green,
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
          ],
        ),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(
              icon: Icon(
                medicine.given ? Icons.cancel : Icons.check_circle,
                color: medicine.given ? Colors.red : const Color(0xFF8B4513),
              ),
              onPressed: () => _toggleMedicineGiven(index),
            ),
            IconButton(
              icon: const Icon(Icons.info, color: Colors.blue),
              onPressed: () => _showMedicineDetail(medicine, context),
            ),
          ],
        ),
        onTap: () => _showMedicineDetail(medicine, context),
      ),
    );
  }

  void _toggleMedicineGiven(int index) {
    setState(() {
      DataService.medicines[index] = Medicine(
        id: DataService.medicines[index].id,
        name: DataService.medicines[index].name,
        patientId: DataService.medicines[index].patientId,
        patientName: DataService.medicines[index].patientName,
        time: DataService.medicines[index].time,
        dosage: DataService.medicines[index].dosage,
        frequency: DataService.medicines[index].frequency,
        given: !DataService.medicines[index].given,
      );
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          DataService.medicines[index].given 
              ? 'Obat ${DataService.medicines[index].name} ditandai sudah diberikan'
              : 'Status obat ${DataService.medicines[index].name} dibatalkan',
        ),
        backgroundColor: const Color(0xFF8B4513),
      ),
    );
  }

  void _showMedicineDetail(Medicine medicine, BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(medicine.name),
        content: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              _buildDetailRow('Pasien', medicine.patientName),
              _buildDetailRow('Waktu Pemberian', medicine.time),
              _buildDetailRow('Dosis', medicine.dosage),
              _buildDetailRow('Frekuensi', medicine.frequency),
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: medicine.given 
                      ? Colors.green.withOpacity(0.1) 
                      : Colors.orange.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  children: [
                    Icon(
                      medicine.given ? Icons.check_circle : Icons.schedule,
                      color: medicine.given ? Colors.green : Colors.orange,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      medicine.given ? 'Sudah diberikan' : 'Belum diberikan',
                      style: TextStyle(
                        color: medicine.given ? Colors.green : Colors.orange,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Tutup'),
          ),
          if (!medicine.given)
            ElevatedButton(
              onPressed: () {
                _toggleMedicineGiven(DataService.medicines.indexWhere((m) => m.id == medicine.id));
                Navigator.pop(context);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF8B4513),
                foregroundColor: Colors.white,
              ),
              child: const Text('Tandai Diberikan'),
            ),
        ],
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 120,
            child: Text(
              '$label:',
              style: const TextStyle(fontWeight: FontWeight.w500),
            ),
          ),
          Expanded(child: Text(value)),
        ],
      ),
    );
  }

  void _showAddMedicineDialog(BuildContext context) {
    final patientController = TextEditingController();
    final medicineController = TextEditingController();
    final timeController = TextEditingController();
    final dosageController = TextEditingController();
    final frequencyController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Tambah Jadwal Obat'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: medicineController,
                decoration: const InputDecoration(
                  labelText: 'Nama Obat',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField(
                decoration: const InputDecoration(
                  labelText: 'Pasien',
                  border: OutlineInputBorder(),
                ),
                items: DataService.patients.map((patient) {
                  return DropdownMenuItem(
                    value: patient.id,
                    child: Text(patient.name),
                  );
                }).toList(),
                onChanged: (value) {},
              ),
              const SizedBox(height: 12),
              TextField(
                controller: timeController,
                decoration: const InputDecoration(
                  labelText: 'Waktu Pemberian (contoh: 08:00 & 20:00)',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: dosageController,
                decoration: const InputDecoration(
                  labelText: 'Dosis (contoh: 1 tablet)',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: frequencyController,
                decoration: const InputDecoration(
                  labelText: 'Frekuensi (contoh: Setiap Hari)',
                  border: OutlineInputBorder(),
                ),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Batal'),
          ),
          ElevatedButton(
            onPressed: () {
              if (medicineController.text.isNotEmpty) {
                setState(() {
                  DataService.addMedicine(Medicine(
                    id: DateTime.now().millisecondsSinceEpoch.toString(),
                    name: medicineController.text,
                    patientId: '1', // Default patient
                    patientName: 'Budi Santoso', // Default patient name
                    time: timeController.text,
                    dosage: dosageController.text,
                    frequency: frequencyController.text,
                    given: false,
                  ));
                });
                
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Jadwal obat berhasil ditambahkan'),
                    backgroundColor: Color(0xFF8B4513),
                  ),
                );
                Navigator.pop(context);
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF8B4513),
              foregroundColor: Colors.white,
            ),
            child: const Text('Simpan'),
          ),
        ],
      ),
    );
  }
}