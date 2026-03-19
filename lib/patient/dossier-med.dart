import 'package:flutter/material.dart';

class MedicalRecordPage extends StatelessWidget {
  const MedicalRecordPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFF),
      appBar: AppBar(
        title: const Text("Dossier Médical", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
        backgroundColor: Colors.white,
        elevation: 0.5,
        foregroundColor: const Color(0xFF0D47A1),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        physics: const BouncingScrollPhysics(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildPatientSummary(),
            const SizedBox(height: 25),
            
            _buildSectionTitle("Informations Vitales", Icons.favorite_rounded),
            _buildVitalInfoCard(),
            const SizedBox(height: 25),

            _buildSectionTitle("Pathologies Chroniques", Icons.assignment_late_outlined),
            _buildChronicConditionsCard(),
            const SizedBox(height: 25),

            _buildSectionTitle("Antécédents Familiaux", Icons.family_restroom_rounded),
            _buildFamilyHistoryCard(),
            const SizedBox(height: 25),

            _buildSectionTitle("Dernières Analyses", Icons.analytics_outlined),
            _buildLabResultsCard(),
            const SizedBox(height: 25),

            _buildSectionTitle("Allergies & Contre-indications", Icons.warning_amber_rounded),
            _buildAlertCard(),
            const SizedBox(height: 25),

            _buildSectionTitle("Traitements en cours", Icons.medication_rounded),
            _buildTreatmentCard(),
            const SizedBox(height: 25),

            _buildSectionTitle("Habitudes & Sommeil", Icons.hotel_rounded),
            _buildLifestyleCard(),
            const SizedBox(height: 25),

            _buildSectionTitle("Antécédents Médicaux", Icons.history_edu_rounded),
            _buildHistoryCard(),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  Widget _buildPatientSummary() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(colors: [Color(0xFF0D47A1), Color(0xFF1976D2)]),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [BoxShadow(color: Colors.blue.withOpacity(0.2), blurRadius: 10, offset: const Offset(0, 5))],
      ),
      child: const Row(
        children: [
          CircleAvatar(
            radius: 30,
            backgroundColor: Colors.white24,
            child: Icon(Icons.person, color: Colors.white, size: 35),
          ),
          SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Patient SanteFocus", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18)),
                Text("ID: SF-2024-001", style: TextStyle(color: Colors.white70, fontSize: 12)),
                SizedBox(height: 5),
                Text("Dernière mise à jour: 22/05/2024", style: TextStyle(color: Colors.white60, fontSize: 10)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title, IconData icon) {
    return Padding(
      padding: const EdgeInsets.only(left: 5, bottom: 12),
      child: Row(
        children: [
          Icon(icon, color: const Color(0xFF0D47A1), size: 22),
          const SizedBox(width: 10),
          Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.black87)),
        ],
      ),
    );
  }

  Widget _buildVitalInfoCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 10)],
      ),
      child: const Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _VitalItem(label: "Groupe", value: "O+", icon: Icons.bloodtype, color: Colors.red),
          _VitalItem(label: "Taille", value: "1.75m", icon: Icons.height, color: Colors.blue),
          _VitalItem(label: "Poids", value: "72kg", icon: Icons.monitor_weight, color: Colors.green),
          _VitalItem(label: "Âge", value: "28 ans", icon: Icons.cake, color: Colors.orange),
        ],
      ),
    );
  }

  Widget _buildChronicConditionsCard() {
    return _buildInfoBox([
      _buildListTile(Icons.emergency_outlined, "Diabète Type 2", "Suivi depuis 2020", Colors.orange),
      _buildListTile(Icons.info_outline, "Goutte", "Crises occasionnelles", Colors.blueGrey),
      _buildListTile(Icons.favorite_outline, "Hypertension", "Sous traitement", Colors.redAccent),
    ]);
  }

  Widget _buildFamilyHistoryCard() {
    return _buildInfoBox([
      _buildListTile(Icons.family_restroom, "Père", "Antécédents cardiaques", Colors.blueGrey),
      _buildListTile(Icons.family_restroom, "Mère", "Diabète", Colors.blueGrey),
    ]);
  }

  Widget _buildLabResultsCard() {
    return _buildInfoBox([
      _buildListTile(Icons.science_outlined, "Glycémie à jeun", "0.95 g/L (Normal)", Colors.purple),
      _buildListTile(Icons.science_outlined, "Cholestérol Total", "1.80 g/L (Normal)", Colors.purple),
      _buildListTile(Icons.science_outlined, "Tension Artérielle", "12/8 mmHg", Colors.purple),
    ]);
  }

  Widget _buildAlertCard() {
    return _buildInfoBox([
      _buildListTile(Icons.block, "Pénicilline", "Réaction allergique cutanée sévère", Colors.red),
      _buildListTile(Icons.block, "Arachides", "Risque de choc anaphylactique", Colors.red),
    ]);
  }

  Widget _buildTreatmentCard() {
    return _buildInfoBox([
      _buildListTile(Icons.medical_services, "Doliprane 1000mg", "1 comprimé matin et soir", Colors.blue),
      _buildListTile(Icons.medical_services, "Amoxicilline", "Terminé le 15/05/2024", Colors.grey),
    ]);
  }

  Widget _buildLifestyleCard() {
    return _buildInfoBox([
      _buildListTile(Icons.bedtime_outlined, "Sommeil", "6-7h par nuit (Moyen)", Colors.indigo),
      _buildListTile(Icons.smoke_free, "Tabac", "Non-fumeur", Colors.green),
      _buildListTile(Icons.fitness_center, "Activité Physique", "3 fois par semaine", Colors.blue),
    ]);
  }

  Widget _buildHistoryCard() {
    return _buildInfoBox([
      _buildListTile(Icons.content_paste_search, "Chirurgie genou", "Opéré en Mars 2022", Colors.teal),
      _buildListTile(Icons.content_paste_search, "Fracture du bras", "Août 2015", Colors.teal),
    ]);
  }

  Widget _buildInfoBox(List<Widget> children) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 10)],
      ),
      child: Column(children: children),
    );
  }

  Widget _buildListTile(IconData icon, String title, String subtitle, Color color) {
    return ListTile(
      leading: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(color: color.withOpacity(0.1), borderRadius: BorderRadius.circular(10)),
        child: Icon(icon, color: color, size: 20),
      ),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
      subtitle: Text(subtitle, style: const TextStyle(fontSize: 12, color: Colors.grey)),
    );
  }
}

class _VitalItem extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;
  final Color color;

  const _VitalItem({required this.label, required this.value, required this.icon, required this.color});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, color: color, size: 24),
        const SizedBox(height: 8),
        Text(value, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
        Text(label, style: const TextStyle(color: Colors.grey, fontSize: 11)),
      ],
    );
  }
}
