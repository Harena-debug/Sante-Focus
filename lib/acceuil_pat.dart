import 'package:flutter/material.dart';
import 'parametre.dart';
import 'notification.dart';
import 'patient/profil.dart';
import 'patient/dossier-med.dart';
import 'patient/ordonnance.dart';
import 'patient/medecins.dart';
import 'patient/vaccin.dart';
import 'patient/urgence.dart';
import 'patient/rdv.dart';

class PatientDashboard extends StatefulWidget {
  const PatientDashboard({super.key});

  @override
  State<PatientDashboard> createState() => _PatientDashboardState();
}

class _PatientDashboardState extends State<PatientDashboard> with SingleTickerProviderStateMixin {
  int _selectedIndex = 0;
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 1000),
      vsync: this,
    );
    _fadeAnimation = CurvedAnimation(parent: _controller, curve: Curves.easeOut);
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  List<Widget> _getPages() {
    return [
      _buildHomeContent(),
      const NotificationPage(),
      const SettingsPage(),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFF),
      body: _getPages()[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        elevation: 10,
        backgroundColor: Colors.white,
        selectedItemColor: const Color(0xFF0D47A1),
        unselectedItemColor: Colors.grey.shade400,
        currentIndex: _selectedIndex,
        type: BottomNavigationBarType.fixed,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.dashboard_rounded), label: "Accueil"),
          BottomNavigationBarItem(icon: Icon(Icons.notifications_none_rounded), label: "Alertes"),
          BottomNavigationBarItem(icon: Icon(Icons.tune_rounded), label: "Paramètres"),
        ],
      ),
    );
  }

  Widget _buildHomeContent() {
    return FadeTransition(
      opacity: _fadeAnimation,
      child: Column(
        children: [
          _buildAnimatedHeader(),
          Expanded(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          "Mes Services Santé",
                          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black87),
                        ),
                        Icon(Icons.grid_view_rounded, color: Colors.blueAccent.withOpacity(0.3), size: 20),
                      ],
                    ),
                    const SizedBox(height: 20),
                    GridView.count(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      crossAxisCount: 2,
                      crossAxisSpacing: 18,
                      mainAxisSpacing: 18,
                      childAspectRatio: 1.1,
                      children: [
                        _buildMenuCard(
                          "Dossier Médical", 
                          "assets/Acceuil/dossier.png", 
                          Colors.teal,
                          onTap: () {
                            Navigator.push(context, MaterialPageRoute(builder: (context) => const MedicalRecordPage()));
                          },
                        ),
                        _buildMenuCard(
                          "Ordonnances", 
                          "assets/Acceuil/ordonnance.png", 
                          Colors.orangeAccent,
                          onTap: () {
                            Navigator.push(context, MaterialPageRoute(builder: (context) => const PrescriptionsPage()));
                          },
                        ),
                        _buildMenuCard(
                          "Mes Médecins", 
                          "assets/Acceuil/medecin.png", 
                          Colors.blueGrey,
                          onTap: () {
                            Navigator.push(context, MaterialPageRoute(builder: (context) => const DoctorsPage()));
                          },
                        ),
                        _buildMenuCard("Messages", "assets/Acceuil/message.png", Colors.blueAccent),
                        _buildMenuCard(
                          "Vaccins", 
                          "assets/Acceuil/Vaccine.png", // Corrigé avec majuscule
                          Colors.green,
                          onTap: () {
                            Navigator.push(context, MaterialPageRoute(builder: (context) => const VaccinePage()));
                          },
                        ),
                        _buildMenuCard(
                          "Urgences", 
                          "assets/Acceuil/urgence.png", 
                          Colors.redAccent,
                          onTap: () {
                            Navigator.push(context, MaterialPageRoute(builder: (context) => const EmergencyPage()));
                          },
                        ),
                        _buildMenuCard("Pharmacie", "assets/Acceuil/pharma.png", Colors.purpleAccent),
                        _buildMenuCard(
                          "Rendez Vous", 
                          "assets/Acceuil/rendez-vous.png", 
                          Colors.purpleAccent,
                          onTap: () {
                            Navigator.push(context, MaterialPageRoute(builder: (context) => const AppointmentPage()));
                          },
                        ),
                      ],
                    ),
                    const SizedBox(height: 30),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAnimatedHeader() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.only(top: 35, left: 24, right: 24, bottom: 20),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(30),
          bottomRight: Radius.circular(30),
        ),
        boxShadow: [
          BoxShadow(color: Colors.black12, blurRadius: 10, offset: Offset(0, 4)),
        ],
      ),
      child: Column(
        children: [
          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Icon(Icons.health_and_safety, color: Colors.blueAccent, size: 30),
              Icon(Icons.medical_services, color: Colors.blueAccent, size: 30),
            ],
          ),
          const SizedBox(height: 15),
          Row(
            children: [
              GestureDetector(
                onTap: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context) => const ProfilePage()));
                },
                child: _buildAvatarBadge(),
              ),
              const SizedBox(width: 15),
              const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Bonjour 👋",
                    style: TextStyle(color: Colors.black54, fontSize: 14),
                  ),
                  Text(
                    "Patient SanteFocus",
                    style: TextStyle(
                      color: Color(0xFF0D47A1),
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildAvatarBadge() {
    return Container(
      padding: const EdgeInsets.all(2),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: Colors.blue.shade100, width: 2),
      ),
      child: CircleAvatar(
        radius: 24,
        backgroundColor: Colors.blue.shade50,
        child: Icon(Icons.person_rounded, color: Colors.blue.shade900, size: 26),
      ),
    );
  }

  Widget _buildMenuCard(String title, String imagePath, Color color, {VoidCallback? onTap}) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: color.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap ?? () {},
          borderRadius: BorderRadius.circular(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.08),
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Image.asset(
                  imagePath,
                  height: 35,
                  width: 35,
                  errorBuilder: (context, error, stackTrace) => Icon(Icons.medical_services, color: color, size: 28),
                ),
              ),
              const SizedBox(height: 10),
              Text(
                title,
                textAlign: TextAlign.center,
                style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 12, color: Colors.black87),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
