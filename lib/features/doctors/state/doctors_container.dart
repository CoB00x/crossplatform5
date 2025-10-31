import 'package:flutter/material.dart';
import '../models/doctor.dart';

class DoctorsContainer extends StatefulWidget {
  final Widget child;

  const DoctorsContainer({required this.child});

  static _DoctorsContainerState of(BuildContext context) {
    return context.findAncestorStateOfType<_DoctorsContainerState>()!;
  }

  @override
  _DoctorsContainerState createState() => _DoctorsContainerState();
}

class _DoctorsContainerState extends State<DoctorsContainer> {
  List<Doctor> _doctors = [
    Doctor(
      id: '1',
      name: 'Др. Иванов А.П.',
      specialty: 'Кардиолог',
      experience: '12 лет',
      rating: '4.8',
      imageUrl: '',
    ),
    Doctor(
      id: '2',
      name: 'Др. Петрова М.С.',
      specialty: 'Терапевт',
      experience: '8 лет',
      rating: '4.9',
      imageUrl: '',
    ),
    Doctor(
      id: '3',
      name: 'Др. Сидоров В.К.',
      specialty: 'Хирург',
      experience: '15 лет',
      rating: '4.7',
      imageUrl: '',
    ),
  ];

  void addDoctor(Doctor doctor) {
    setState(() {
      _doctors.add(doctor);
    });
  }

  void removeDoctor(String id) {
    setState(() {
      _doctors.removeWhere((doctor) => doctor.id == id);
    });
  }

  List<Doctor> get doctors => _doctors;

  @override
  Widget build(BuildContext context) {
    return widget.child;
  }
}