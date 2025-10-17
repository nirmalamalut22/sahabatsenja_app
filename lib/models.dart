// Model untuk data aplikasi
class Patient {
  final String id;
  final String name;
  final int age;
  final String condition;
  final String room;
  final String contact;
  final String familyContact;
  final String notes;

  Patient({
    required this.id,
    required this.name,
    required this.age,
    required this.condition,
    required this.room,
    required this.contact,
    required this.familyContact,
    required this.notes,
  });
}

class Medicine {
  final String id;
  final String name;
  final String patientId;
  final String patientName;
  final String time;
  final String dosage;
  final String frequency;
  final bool given;

  Medicine({
    required this.id,
    required this.name,
    required this.patientId,
    required this.patientName,
    required this.time,
    required this.dosage,
    required this.frequency,
    required this.given,
  });
}

class Schedule {
  final String id;
  final String activity;
  final String time;
  final String frequency;
  final String participants;
  final String description;

  Schedule({
    required this.id,
    required this.activity,
    required this.time,
    required this.frequency,
    required this.participants,
    required this.description,
  });
}

class DailyReport {
  final String id;
  final DateTime date;
  final String nurseName;
  final String patientCondition;
  final String medicationGiven;
  final String activities;
  final String notes;

  DailyReport({
    required this.id,
    required this.date,
    required this.nurseName,
    required this.patientCondition,
    required this.medicationGiven,
    required this.activities,
    required this.notes,
  });
}

class Consultation {
  final String id;
  final String patientName;
  final DateTime date;
  final String doctorName;
  final String diagnosis;
  final String prescription;
  final String notes;

  Consultation({
    required this.id,
    required this.patientName,
    required this.date,
    required this.doctorName,
    required this.diagnosis,
    required this.prescription,
    required this.notes,
  });
}

class FamilyChat {
  final String id;
  final String patientName;
  final String familyName;
  final String message;
  final DateTime timestamp;
  final bool isFromFamily;

  FamilyChat({
    required this.id,
    required this.patientName,
    required this.familyName,
    required this.message,
    required this.timestamp,
    required this.isFromFamily,
  });
}