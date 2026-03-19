import 'package:flutter/material.dart';

class PrescriptionsPage extends StatelessWidget {
  const PrescriptionsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFF),
      appBar: AppBar(
        title: const Text("Mes Ordonnances",
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
        backgroundColor: Colors.white,
        elevation: 0.5,
        foregroundColor: const Color(0xFF0D47A1),
        centerTitle: true,
      ),
      body: Column(
        children: [
          _buildSearchHeader(),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(20),
              physics: const BouncingScrollPhysics(),
              children: [
                _buildArchiveTitle("Ordonnances Récentes"),
                _buildPrescriptionCard(
                  context,
                  "Dr. Jean Dupont",
                  "Généraliste",
                  "15 Mai 2024",
                  "En cours",
                  Colors.green,
                ),
                _buildPrescriptionCard(
                  context,
                  "Dr. Sarah Mansour",
                  "Cardiologue",
                  "02 Mai 2024",
                  "Terminée",
                  Colors.grey,
                ),
                const SizedBox(height: 20),
                _buildArchiveTitle("Archives (2023)"),
                _buildPrescriptionCard(
                  context,
                  "Dr. Alice Ndiaye",
                  "Dentiste",
                  "20 Déc. 2023",
                  "Terminée",
                  Colors.grey,
                ),
                _buildPrescriptionCard(
                  context,
                  "Dr. Jean Dupont",
                  "Généraliste",
                  "10 Nov. 2023",
                  "Terminée",
                  Colors.grey,
                ),
                _buildPrescriptionCard(
                  context,
                  "Dr. Moussa Sow",
                  "Ophtalmologue",
                  "15 Sept. 2023",
                  "Terminée",
                  Colors.grey,
                ),
              ],
            ),
          ),
        ],
      ),
      // Retrait du FloatingActionButton car le patient ne peut rien ajouter
    );
  }

  Widget _buildSearchHeader() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
      color: Colors.white,
      child: TextField(
        readOnly: true, // Le patient ne fait que consulter
        decoration: InputDecoration(
          hintText: "Rechercher une ordonnance...",
          prefixIcon: const Icon(Icons.search_rounded, color: Colors.grey),
          filled: true,
          fillColor: const Color(0xFFF8FAFF),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
            borderSide: BorderSide.none,
          ),
          contentPadding: const EdgeInsets.symmetric(vertical: 0),
        ),
      ),
    );
  }

  Widget _buildArchiveTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15, top: 10),
      child: Text(
        title,
        style: const TextStyle(
            fontSize: 16, fontWeight: FontWeight.bold, color: Colors.black54),
      ),
    );
  }

  Widget _buildPrescriptionCard(BuildContext context, String doctor,
      String specialty, String date, String status, Color statusColor) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withValues(alpha: 0.03),
              blurRadius: 10,
              offset: const Offset(0, 4)),
        ],
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.all(15),
        leading: Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: const Color(0xFF0D47A1).withValues(alpha: 0.05),
            borderRadius: BorderRadius.circular(15),
          ),
          child:
              const Icon(Icons.description_outlined, color: Color(0xFF0D47A1)),
        ),
        title: Text(doctor,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(specialty,
                style: const TextStyle(fontSize: 12, color: Colors.grey)),
            const SizedBox(height: 5),
            Row(
              children: [
                const Icon(Icons.calendar_today_rounded,
                    size: 12, color: Colors.grey),
                const SizedBox(width: 5),
                Text(date,
                    style: const TextStyle(fontSize: 11, color: Colors.grey)),
              ],
            ),
          ],
        ),
        trailing: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: statusColor.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                status,
                style: TextStyle(
                    color: statusColor,
                    fontSize: 10,
                    fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 8),
            const Icon(Icons.chevron_right_rounded, color: Colors.grey),
          ],
        ),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => PrescriptionDetailPage(
                doctor: doctor,
                specialty: specialty,
                date: date,
                status: status,
                statusColor: statusColor,
              ),
            ),
          );
        },
      ),
    );
  }
}

class PrescriptionDetailPage extends StatelessWidget {
  final String doctor;
  final String specialty;
  final String date;
  final String status;
  final Color statusColor;

  const PrescriptionDetailPage({
    super.key,
    required this.doctor,
    required this.specialty,
    required this.date,
    required this.status,
    required this.statusColor,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text("Détails de l'ordonnance",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        backgroundColor: Colors.white,
        elevation: 0,
        foregroundColor: const Color(0xFF0D47A1),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // En-tête du Docteur
            Row(
              children: [
                CircleAvatar(
                  radius: 30,
                  backgroundColor: const Color(0xFF0D47A1).withValues(alpha: 0.1),
                  child: const Icon(Icons.person_rounded,
                      size: 40, color: Color(0xFF0D47A1)),
                ),
                const SizedBox(width: 15),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(doctor,
                        style: const TextStyle(
                            fontSize: 18, fontWeight: FontWeight.bold)),
                    Text(specialty,
                        style: const TextStyle(color: Colors.grey)),
                  ],
                ),
              ],
            ),
            const Divider(height: 40),

            // Infos de l'ordonnance
            _buildInfoRow(Icons.calendar_month, "Date de prescription", date),
            _buildInfoRow(Icons.info_outline, "Statut", status,
                textColor: statusColor),

            const SizedBox(height: 30),
            const Text("Médicaments & Instructions",
                style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF0D47A1))),
            const SizedBox(height: 15),

            // Liste fictive de médicaments (Lecture seule)
            _buildMedicationItem("Paracétamol 500mg",
                "1 comprimé, 3 fois par jour pendant 5 jours"),
            _buildMedicationItem("Amoxicilline 1g",
                "1 gélule matin et soir au milieu des repas"),
            _buildMedicationItem(
                "Sirop Toplexil", "1 mesure, soir au coucher si toux"),

            const SizedBox(height: 30),
            const Text("Note du médecin",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            const Text(
              "Reposez-vous bien et buvez beaucoup d'eau. Revenir me voir si la fièvre persiste après 3 jours.",
              style:
                  TextStyle(color: Colors.black87, fontStyle: FontStyle.italic),
            ),
            const SizedBox(height: 40),
            
            // Note de bas de page pour confirmer la lecture seule
            Center(
              child: Text(
                "Document numérique certifié par SanteFocus",
                style: TextStyle(color: Colors.grey.shade400, fontSize: 12),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(IconData icon, String label, String value,
      {Color? textColor}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Icon(icon, size: 20, color: Colors.grey),
          const SizedBox(width: 10),
          Text("$label : ", style: const TextStyle(fontWeight: FontWeight.w500)),
          Expanded(
            child: Text(value,
                style: TextStyle(
                    color: textColor ?? Colors.black87,
                    fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }

  Widget _buildMedicationItem(String name, String instruction) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: const Color(0xFFF8FAFF),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.blue.withValues(alpha: 0.1)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(name,
              style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 15,
                  color: Colors.black87)),
          const SizedBox(height: 4),
          Text(instruction,
              style: const TextStyle(fontSize: 13, color: Colors.black54)),
        ],
      ),
    );
  }
}
