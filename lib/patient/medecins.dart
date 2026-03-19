import 'package:flutter/material.dart';

class DoctorsPage extends StatefulWidget {
  const DoctorsPage({super.key});

  @override
  State<DoctorsPage> createState() => _DoctorsPageState();
}

class _DoctorsPageState extends State<DoctorsPage> {
  String _selectedFilter = "Tous";

  final List<Map<String, dynamic>> _allDoctors = [
    {
      "name": "Dr. Jean Dupont",
      "specialty": "Généraliste",
      "exp": "12 ans d'expérience",
      "loc": "Clinique de l'Espoir",
      "status": "Disponible",
      "color": Colors.green,
    },
    {
      "name": "Dr. Sarah Mansour",
      "specialty": "Cardiologue",
      "exp": "8 ans d'expérience",
      "loc": "Hôpital Principal",
      "status": "En consultation",
      "color": Colors.orange,
    },
    {
      "name": "Dr. Alice Ndiaye",
      "specialty": "Dentiste",
      "exp": "15 ans d'expérience",
      "loc": "Cabinet Dentaire Pro",
      "status": "Disponible",
      "color": Colors.green,
    },
    {
      "name": "Dr. Moussa Sow",
      "specialty": "Ophtalmologue",
      "exp": "5 ans d'expérience",
      "loc": "Centre de Vision",
      "status": "Indisponible",
      "color": Colors.red,
    },
    {
      "name": "Dr. Fatou Kane",
      "specialty": "Pédiatre",
      "exp": "10 ans d'expérience",
      "loc": "Pôle Mère-Enfant",
      "status": "Disponible",
      "color": Colors.green,
    },
  ];

  List<Map<String, dynamic>> get _filteredDoctors {
    if (_selectedFilter == "Tous") {
      return _allDoctors;
    }
    return _allDoctors
        .where((doc) => doc["specialty"].toString().contains(_selectedFilter.substring(0, _selectedFilter.length - 1)))
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFF),
      appBar: AppBar(
        title: const Text("Nos Médecins",
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
        backgroundColor: Colors.white,
        elevation: 0.5,
        foregroundColor: const Color(0xFF0D47A1),
        centerTitle: true,
      ),
      body: Column(
        children: [
          _buildSearchAndFilter(),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(20),
              physics: const BouncingScrollPhysics(),
              children: [
                _buildSectionTitle("Médecins Disponibles"),
                const SizedBox(height: 10),
                ..._filteredDoctors.map((doc) => _buildDoctorCard(
                      context,
                      doc["name"],
                      doc["specialty"],
                      doc["exp"],
                      doc["loc"],
                      doc["status"],
                      doc["color"],
                    )),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchAndFilter() {
    return Container(
      padding: const EdgeInsets.all(20),
      color: Colors.white,
      child: Column(
        children: [
          TextField(
            readOnly: true,
            decoration: InputDecoration(
              hintText: "Rechercher un médecin ou une spécialité...",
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
          const SizedBox(height: 15),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            physics: const BouncingScrollPhysics(),
            child: Row(
              children: [
                _buildFilterChip("Tous"),
                _buildFilterChip("Généralistes"),
                _buildFilterChip("Cardiologues"),
                _buildFilterChip("Dentistes"),
                _buildFilterChip("Pédiatres"),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterChip(String label) {
    bool isSelected = _selectedFilter == label;
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedFilter = label;
        });
      },
      child: Container(
        margin: const EdgeInsets.only(right: 10),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFF0D47A1) : Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isSelected ? const Color(0xFF0D47A1) : Colors.grey.shade300,
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: isSelected ? Colors.white : Colors.grey.shade600,
            fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
            fontSize: 13,
          ),
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
          fontSize: 16, fontWeight: FontWeight.bold, color: Colors.black87),
    );
  }

  Widget _buildDoctorCard(BuildContext context, String name, String specialty,
      String experience, String location, String status, Color statusColor) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withOpacity(0.03),
              blurRadius: 10,
              offset: const Offset(0, 4)),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () {
            _showDoctorDetails(context, name, specialty, experience, location,
                status, statusColor);
          },
          borderRadius: BorderRadius.circular(20),
          child: Padding(
            padding: const EdgeInsets.all(15),
            child: Row(
              children: [
                Container(
                  width: 70,
                  height: 70,
                  decoration: BoxDecoration(
                    color: const Color(0xFF0D47A1).withOpacity(0.05),
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: const Icon(Icons.person_3_rounded,
                      size: 40, color: Color(0xFF0D47A1)),
                ),
                const SizedBox(width: 15),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(name,
                              style: const TextStyle(
                                  fontWeight: FontWeight.bold, fontSize: 16)),
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 8, vertical: 4),
                            decoration: BoxDecoration(
                              color: statusColor.withOpacity(0.1),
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
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(specialty,
                          style: const TextStyle(
                              color: Color(0xFF0D47A1),
                              fontWeight: FontWeight.w600,
                              fontSize: 13)),
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          const Icon(Icons.business_rounded,
                              size: 14, color: Colors.grey),
                          const SizedBox(width: 5),
                          Text(location,
                              style: const TextStyle(
                                  fontSize: 12, color: Colors.grey)),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          const Icon(Icons.history_edu_rounded,
                              size: 14, color: Colors.grey),
                          const SizedBox(width: 5),
                          Text(experience,
                              style: const TextStyle(
                                  fontSize: 12, color: Colors.grey)),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _showDoctorDetails(BuildContext context, String name, String specialty,
      String experience, String location, String status, Color statusColor) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        height: MediaQuery.of(context).size.height * 0.75,
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(30),
            topRight: Radius.circular(30),
          ),
        ),
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 40,
                height: 5,
                decoration: BoxDecoration(
                  color: Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
            const SizedBox(height: 25),
            Row(
              children: [
                CircleAvatar(
                  radius: 40,
                  backgroundColor:
                      const Color(0xFF0D47A1).withOpacity(0.1),
                  child: const Icon(Icons.person_3_rounded,
                      size: 50, color: Color(0xFF0D47A1)),
                ),
                const SizedBox(width: 20),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(name,
                          style: const TextStyle(
                              fontSize: 22, fontWeight: FontWeight.bold)),
                      Text(specialty,
                          style: const TextStyle(
                              fontSize: 16,
                              color: Color(0xFF0D47A1),
                              fontWeight: FontWeight.w500)),
                      const SizedBox(height: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 5),
                        decoration: BoxDecoration(
                          color: statusColor.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Text(
                          status,
                          style: TextStyle(
                              color: statusColor,
                              fontWeight: FontWeight.bold,
                              fontSize: 12),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const Divider(height: 40),
            _buildInfoDetail(
                Icons.location_on_rounded, "Lieu d'exercice", location),
            _buildInfoDetail(
                Icons.work_history_rounded, "Expérience", experience),
            _buildInfoDetail(Icons.school_rounded, "Formation",
                "Diplôme d'État de Docteur en Médecine"),
            _buildInfoDetail(
                Icons.language_rounded, "Langues", "Français, Anglais, Wolof"),
            const SizedBox(height: 25),
            const Text(
              "À propos",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Text(
              "Le $name est un expert en $specialty avec plus de $experience. Il est reconnu pour son approche humaine et son professionnalisme au sein de $location.",
              style: const TextStyle(color: Colors.black87, height: 1.5),
            ),
            const Spacer(),
            Center(
              child: Text(
                "Informations consultatives uniquement",
                style: TextStyle(color: Colors.grey.shade400, fontSize: 12),
              ),
            ),
            const SizedBox(height: 10),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoDetail(IconData icon, String title, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Icon(icon, size: 20, color: Colors.grey),
          const SizedBox(width: 15),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title,
                  style: const TextStyle(fontSize: 12, color: Colors.grey)),
              Text(value,
                  style: const TextStyle(
                      fontSize: 14, fontWeight: FontWeight.w600)),
            ],
          ),
        ],
      ),
    );
  }
}
