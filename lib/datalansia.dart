import 'package:flutter/material.dart';
import 'models.dart';
import 'data_service.dart';

class PatientsPage extends StatefulWidget {
  const PatientsPage({super.key});

  @override
  State<PatientsPage> createState() => _PatientsPageState();
}

class _PatientsPageState extends State<PatientsPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showAddPatientDialog(context),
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
                  'Data Lansia',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF5D4037),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Kelola data ${DataService.patients.length} lansia di panti',
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.grey.shade600,
                  ),
                ),
              ],
            ),
          ),

          // Search Bar
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Cari lansia...',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ),

          // Patients List
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: DataService.patients.length,
              itemBuilder: (context, index) {
                final patient = DataService.patients[index];
                return _buildPatientCard(patient, context);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPatientCard(Patient patient, BuildContext context) {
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
            color: const Color(0xFF8B4513).withOpacity(0.1),
            shape: BoxShape.circle,
          ),
          child: const Icon(Icons.person, color: Color(0xFF8B4513)),
        ),
        title: Text(
          patient.name,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 4),
            Text('Usia: ${patient.age} tahun'),
            Text('Kamar: ${patient.room}'),
            Text('Kondisi: ${patient.condition}'),
            const SizedBox(height: 8),
            Row(
              children: [
                Icon(Icons.phone, size: 14, color: Colors.grey.shade600),
                const SizedBox(width: 4),
                Text(
                  patient.contact,
                  style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
                ),
              ],
            ),
          ],
        ),
        trailing: PopupMenuButton(
          itemBuilder: (context) => [
            const PopupMenuItem(
              value: 'detail',
              child: ListTile(
                leading: Icon(Icons.info),
                title: Text('Detail'),
              ),
            ),
            const PopupMenuItem(
              value: 'edit',
              child: ListTile(
                leading: Icon(Icons.edit),
                title: Text('Edit'),
              ),
            ),
            const PopupMenuItem(
              value: 'medicine',
              child: ListTile(
                leading: Icon(Icons.medication),
                title: Text('Jadwal Obat'),
              ),
            ),
          ],
          onSelected: (value) => _handlePatientAction(value, patient, context),
        ),
        onTap: () => _showPatientDetail(patient, context),
      ),
    );
  }

  void _handlePatientAction(String action, Patient patient, BuildContext context) {
    switch (action) {
      case 'detail':
        _showPatientDetail(patient, context);
        break;
      case 'edit':
        _showEditPatientDialog(patient, context);
        break;
      case 'medicine':
        _showPatientMedicine(patient, context);
        break;
    }
  }

  void _showPatientDetail(Patient patient, BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Detail ${patient.name}'),
        content: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              _buildDetailItem('Usia', '${patient.age} tahun'),
              _buildDetailItem('Kamar', patient.room),
              _buildDetailItem('Kondisi Kesehatan', patient.condition),
              _buildDetailItem('Kontak', patient.contact),
              _buildDetailItem('Kontak Keluarga', patient.familyContact),
              _buildDetailItem('Catatan', patient.notes),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Tutup'),
          ),
        ],
      ),
    );
  }

  Widget _buildDetailItem(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
          Text(value),
          const SizedBox(height: 8),
        ],
      ),
    );
  }

  void _showAddPatientDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Tambah Lansia Baru'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(decoration: const InputDecoration(labelText: 'Nama Lengkap')),
              TextField(decoration: const InputDecoration(labelText: 'Usia'), keyboardType: TextInputType.number),
              TextField(decoration: const InputDecoration(labelText: 'Kondisi Kesehatan')),
              TextField(decoration: const InputDecoration(labelText: 'Kamar')),
              TextField(decoration: const InputDecoration(labelText: 'Kontak'), keyboardType: TextInputType.phone),
              TextField(decoration: const InputDecoration(labelText: 'Kontak Keluarga')),
              TextField(decoration: const InputDecoration(labelText: 'Catatan'), maxLines: 3),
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
              // Tambahkan logika save patient di sini
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Lansia berhasil ditambahkan'),
                  backgroundColor: Color(0xFF8B4513),
                ),
              );
              Navigator.pop(context);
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

  void _showEditPatientDialog(Patient patient, BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Edit ${patient.name}'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(decoration: InputDecoration(labelText: 'Nama', hintText: patient.name)),
              TextField(decoration: InputDecoration(labelText: 'Usia', hintText: patient.age.toString())),
              TextField(decoration: InputDecoration(labelText: 'Kondisi', hintText: patient.condition)),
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
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('Data ${patient.name} berhasil diupdate'),
                  backgroundColor: const Color(0xFF8B4513),
                ),
              );
              Navigator.pop(context);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF8B4513),
              foregroundColor: Colors.white,
            ),
            child: const Text('Update'),
          ),
        ],
      ),
    );
  }

  void _showPatientMedicine(Patient patient, BuildContext context) {
    final patientMedicines = DataService.medicines.where((m) => m.patientId == patient.id).toList();
    
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Jadwal Obat ${patient.name}'),
        content: SizedBox(
          width: double.maxFinite,
          child: patientMedicines.isEmpty
              ? const Text('Belum ada jadwal obat untuk pasien ini')
              : ListView.builder(
                  shrinkWrap: true,
                  itemCount: patientMedicines.length,
                  itemBuilder: (context, index) {
                    final medicine = patientMedicines[index];
                    return ListTile(
                      leading: Icon(Icons.medication, color: medicine.given ? Colors.green : Colors.orange),
                      title: Text(medicine.name),
                      subtitle: Text('${medicine.time} - ${medicine.dosage}'),
                      trailing: Text(medicine.given ? '✅' : '⏳'),
                    );
                  },
                ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Tutup'),
          ),
        ],
      ),
    );
  }
}