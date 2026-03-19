import 'package:flutter/material.dart';

class AppointmentPage extends StatefulWidget {
  const AppointmentPage({super.key});

  @override
  State<AppointmentPage> createState() => _AppointmentPageState();
}

class _AppointmentPageState extends State<AppointmentPage> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFF),
      appBar: AppBar(
        title: const Text("Rendez-vous",
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
        backgroundColor: Colors.white,
        elevation: 0.5,
        foregroundColor: const Color(0xFF0D47A1),
        centerTitle: true,
        bottom: TabBar(
          controller: _tabController,
          labelColor: const Color(0xFF0D47A1),
          unselectedLabelColor: Colors.grey,
          indicatorColor: const Color(0xFF0D47A1),
          tabs: const [
            Tab(text: "Mes Rendez-vous"),
            Tab(text: "Prendre RDV"),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildMyAppointmentsTab(),
          _buildBookAppointmentTab(),
        ],
      ),
    );
  }

  Widget _buildMyAppointmentsTab() {
    return ListView(
      padding: const EdgeInsets.all(20),
      physics: const BouncingScrollPhysics(),
      children: [
        _buildSectionTitle("À venir"),
        const SizedBox(height: 15),
        _buildAppointmentCard(
          "Dr. Sarah Mansour",
          "Cardiologue",
          "Demain, 10:30",
          "Hôpital Principal",
          Colors.blueAccent,
          true,
        ),
        _buildAppointmentCard(
          "Dr. Jean Dupont",
          "Généraliste",
          "12 Juin, 14:00",
          "Clinique de l'Espoir",
          Colors.green,
          true,
        ),
        const SizedBox(height: 30),
        _buildSectionTitle("Historique"),
        const SizedBox(height: 15),
        _buildAppointmentCard(
          "Dr. Alice Ndiaye",
          "Dentiste",
          "20 Mai, 09:15",
          "Cabinet Dentaire Pro",
          Colors.grey,
          false,
        ),
      ],
    );
  }

  Widget _buildBookAppointmentTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Réservez une consultation en quelques clics",
            style: TextStyle(fontSize: 16, color: Colors.black54),
          ),
          const SizedBox(height: 25),
          _buildStepTitle("1. Choisir le type de consultation"),
          const SizedBox(height: 15),
          _buildConsultationTypeGrid(),
          const SizedBox(height: 30),
          _buildStepTitle("2. Sélectionner un médecin disponible"),
          const SizedBox(height: 15),
          _buildDoctorSelectionList(),
          const SizedBox(height: 30),
          Center(
            child: ElevatedButton(
              onPressed: () {
                _showBookingSuccessDialog();
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF0D47A1),
                padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
              ),
              child: const Text("VÉRIFIER LES DISPONIBILITÉS", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black87),
    );
  }

  Widget _buildStepTitle(String title) {
    return Text(
      title,
      style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: Color(0xFF0D47A1)),
    );
  }

  Widget _buildAppointmentCard(String doctor, String specialty, String time, String location, Color color, bool isUpcoming) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 10, offset: const Offset(0, 4)),
        ],
        border: Border.all(color: color.withOpacity(0.1)),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(15),
            ),
            child: Icon(Icons.calendar_today_rounded, color: color, size: 24),
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(doctor, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                Text(specialty, style: TextStyle(color: color, fontSize: 13, fontWeight: FontWeight.w600)),
                const SizedBox(height: 8),
                Row(
                  children: [
                    const Icon(Icons.access_time, size: 14, color: Colors.grey),
                    const SizedBox(width: 5),
                    Text(time, style: const TextStyle(fontSize: 13, color: Colors.black54)),
                  ],
                ),
                Row(
                  children: [
                    const Icon(Icons.location_on_outlined, size: 14, color: Colors.grey),
                    const SizedBox(width: 5),
                    Text(location, style: const TextStyle(fontSize: 13, color: Colors.black54)),
                  ],
                ),
              ],
            ),
          ),
          if (isUpcoming)
            const Icon(Icons.chevron_right_rounded, color: Colors.grey),
        ],
      ),
    );
  }

  Widget _buildConsultationTypeGrid() {
    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 2,
      crossAxisSpacing: 15,
      mainAxisSpacing: 15,
      childAspectRatio: 2.5,
      children: [
        _buildTypeChip("Générale", Icons.medical_services, true),
        _buildTypeChip("Spécialisée", Icons.biotech, false),
        _buildTypeChip("Dentaire", Icons.biotech, false),
        _buildTypeChip("Contrôle", Icons.visibility, false),
      ],
    );
  }

  Widget _buildTypeChip(String label, IconData icon, bool isSelected) {
    return Container(
      decoration: BoxDecoration(
        color: isSelected ? const Color(0xFF0D47A1) : Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: isSelected ? const Color(0xFF0D47A1) : Colors.grey.shade300),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: isSelected ? Colors.white : Colors.grey, size: 18),
          const SizedBox(width: 8),
          Text(label, style: TextStyle(color: isSelected ? Colors.white : Colors.black87, fontWeight: FontWeight.bold, fontSize: 13)),
        ],
      ),
    );
  }

  Widget _buildDoctorSelectionList() {
    return Column(
      children: [
        _buildDoctorMiniCard("Dr. Sarah Mansour", "Cardiologue", "Prochaine dispo: Aujourd'hui"),
        _buildDoctorMiniCard("Dr. Jean Dupont", "Généraliste", "Prochaine dispo: Demain"),
      ],
    );
  }

  Widget _buildDoctorMiniCard(String name, String specialty, String availability) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Row(
        children: [
          const CircleAvatar(
            backgroundColor: Color(0xFFF0F4FF),
            child: Icon(Icons.person, color: Color(0xFF0D47A1)),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                Text(specialty, style: const TextStyle(color: Colors.grey, fontSize: 12)),
                Text(availability, style: const TextStyle(color: Colors.green, fontSize: 11, fontWeight: FontWeight.bold)),
              ],
            ),
          ),
          const Radio(value: false, groupValue: true, onChanged: null),
        ],
      ),
    );
  }

  void _showBookingSuccessDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Column(
          children: [
            Icon(Icons.check_circle_outline_rounded, color: Colors.green, size: 60),
            SizedBox(height: 15),
            Text("Recherche en cours", style: TextStyle(fontWeight: FontWeight.bold)),
          ],
        ),
        content: const Text("Nous recherchons les meilleurs créneaux pour vous. Vous recevrez une notification de confirmation.", textAlign: TextAlign.center),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("COMPRIS", style: TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF0D47A1))),
          ),
        ],
      ),
    );
  }
}
