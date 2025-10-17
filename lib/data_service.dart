import 'models.dart';

class DataService {
  // Data sample untuk demo
  static List<Patient> patients = [
    Patient(
      id: '1',
      name: 'Budi Santoso',
      age: 75,
      condition: 'Hipertensi, Diabetes',
      room: '101',
      contact: '08123456789',
      familyContact: '08129876543 (Anak - Sari)',
      notes: 'Perlu monitor tekanan darah 2x sehari',
    ),
    Patient(
      id: '2',
      name: 'Siti Rahayu',
      age: 68,
      condition: 'Diabetes, Arthritis',
      room: '102',
      contact: '08123456780',
      familyContact: '08129876544 (Cucu - Rina)',
      notes: 'Kontrol gula darah pagi dan sore',
    ),
    Patient(
      id: '3',
      name: 'Mulyadi',
      age: 80,
      condition: 'Jantung, Hipertensi',
      room: '103',
      contact: '08123456781',
      familyContact: '08129876545 (Anak - Budi)',
      notes: 'Perawatan luka di kaki',
    ),
    Patient(
      id: '4',
      name: 'Sri Lestari',
      age: 72,
      condition: 'Demensia, Osteoporosis',
      room: '104',
      contact: '08123456782',
      familyContact: '08129876546 (Keponakan - Dian)',
      notes: 'Perlu pendampingan terus',
    ),
  ];

  static List<Medicine> medicines = [
    Medicine(
      id: '1',
      name: 'Obat Hipertensi',
      patientId: '1',
      patientName: 'Budi Santoso',
      time: '07:00 & 19:00',
      dosage: '1 tablet',
      frequency: 'Setiap Hari',
      given: false,
    ),
    Medicine(
      id: '2',
      name: 'Insulin',
      patientId: '2',
      patientName: 'Siti Rahayu',
      time: '08:00 & 20:00',
      dosage: '10 unit',
      frequency: 'Setiap Hari',
      given: true,
    ),
    Medicine(
      id: '3',
      name: 'Vitamin D',
      patientId: '3',
      patientName: 'Mulyadi',
      time: '09:00',
      dosage: '1 kapsul',
      frequency: 'Setiap Hari',
      given: false,
    ),
  ];

  static List<Schedule> schedules = [
    Schedule(
      id: '1',
      activity: 'Senam Pagi Lansia',
      time: '07:30',
      frequency: 'Setiap Hari',
      participants: 'Semua Lansia',
      description: 'Senam ringan untuk melenturkan persendian dan melancarkan peredaran darah',
    ),
    Schedule(
      id: '2',
      activity: 'Pemeriksaan Kesehatan Rutin',
      time: '09:00',
      frequency: 'Senin & Kamis',
      participants: 'Semua Lansia',
      description: 'Pemeriksaan tekanan darah, gula darah, dan kondisi umum',
    ),
    Schedule(
      id: '3',
      activity: 'Terapi Fisik',
      time: '14:00',
      frequency: 'Selasa & Jumat',
      participants: 'Mulyadi, Sri Lestari',
      description: 'Terapi untuk pemulihan mobilitas dan kekuatan otot',
    ),
    Schedule(
      id: '4',
      activity: 'Kegiatan Sosial & Bercerita',
      time: '16:00',
      frequency: 'Rabu',
      participants: 'Semua Lansia',
      description: 'Sesi berbagi cerita dan pengalaman hidup',
    ),
  ];

  static List<DailyReport> dailyReports = [
    DailyReport(
      id: '1',
      date: DateTime.now(),
      nurseName: 'Perawat Sahabat Senja',
      patientCondition: 'Stabil, semua lansia dalam kondisi baik',
      medicationGiven: 'Obat hipertensi, insulin, vitamin D',
      activities: 'Senam pagi, pemeriksaan kesehatan, terapi fisik',
      notes: 'Budi Santoso sedikit pusing, sudah diberikan obat',
    ),
  ];

  static List<Consultation> consultations = [
    Consultation(
      id: '1',
      patientName: 'Budi Santoso',
      date: DateTime(2024, 1, 15),
      doctorName: 'Dr. Ahmad Wijaya',
      diagnosis: 'Hipertensi terkontrol',
      prescription: 'Lanjutkan obat hipertensi, kurangi garam',
      notes: 'Kontrol 2 minggu lagi',
    ),
  ];

  static List<FamilyChat> familyChats = [
    FamilyChat(
      id: '1',
      patientName: 'Budi Santoso',
      familyName: 'Sari',
      message: 'Apa kondisi ayah hari ini baik?',
      timestamp: DateTime.now().subtract(Duration(hours: 2)),
      isFromFamily: true,
    ),
    FamilyChat(
      id: '2',
      patientName: 'Budi Santoso',
      familyName: 'Perawat',
      message: 'Kondisi ayah baik, sudah minum obat dan senam pagi',
      timestamp: DateTime.now().subtract(Duration(hours: 1)),
      isFromFamily: false,
    ),
  ];

  // Methods untuk operasi data
  static void addPatient(Patient patient) {
    patients.add(patient);
  }

  static void updateMedicineGiven(String medicineId, bool given) {
    var medicine = medicines.firstWhere((m) => m.id == medicineId);
    medicine = Medicine(
      id: medicine.id,
      name: medicine.name,
      patientId: medicine.patientId,
      patientName: medicine.patientName,
      time: medicine.time,
      dosage: medicine.dosage,
      frequency: medicine.frequency,
      given: given,
    );
  }

  static void addMedicine(Medicine medicine) {
    medicines.add(medicine);
  }

  static void addSchedule(Schedule schedule) {
    schedules.add(schedule);
  }

  static void addDailyReport(DailyReport report) {
    dailyReports.add(report);
  }

  static void addConsultation(Consultation consultation) {
    consultations.add(consultation);
  }

  static void addFamilyChat(FamilyChat chat) {
    familyChats.add(chat);
  }
}