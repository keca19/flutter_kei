import 'package:flutter/material.dart';
import '../models/employee_model.dart';

class Employee extends StatelessWidget {
  Employee({super.key});

  // Data pegawai
  final List<EmployeeModel> data = [
    EmployeeModel(
      id: "1",
      employeeName: "Deny Hidayatullah",
      employeeSalary: "320800",
      employeeAge: "54",
      profileImage: "",
    ),
    EmployeeModel(
      id: "2",
      employeeName: "Arie Gunawan",
      employeeSalary: "40000",
      employeeAge: "45",
      profileImage: "",
    ),
    EmployeeModel(
      id: "3",
      employeeName: "Sari Ningsih",
      employeeSalary: "120000",
      employeeAge: "60",
      profileImage: "",
    ),
    EmployeeModel(
      id: "4",
      employeeName: "Dhieka A. Lantana",
      employeeSalary: "28000",
      employeeAge: "37",
      profileImage: "",
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Karyawan CRUD'),
      ),
      body: ListView.builder(
        itemCount: data.length,
        itemBuilder: (context, index) {
          return Card(
            elevation: 8,
            margin: const EdgeInsets.symmetric(
              horizontal: 10,
              vertical: 5,
            ),
            child: ListTile(
              leading: CircleAvatar(
                child: Text(data[index].employeeName[0]),
              ),
              title: Text(
                data[index].employeeName,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              subtitle: Text(
                'Umur: ${data[index].employeeAge} Tahun',
              ),
              trailing: Text(
                'Rp ${data[index].employeeSalary}',
                style: const TextStyle(
                  color: Colors.green,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}