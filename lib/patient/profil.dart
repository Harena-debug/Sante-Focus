import 'package:flutter/material.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  final _formKey = GlobalKey<FormState>();
  
  // Contrôleurs pour les informations personnelles
  final _nameController = TextEditingController(text: "Patient SanteFocus");
  final _emailController = TextEditingController(text: "patient@santefocus.com");
  final _phoneController = TextEditingController(text: "+221 77 123 45 67");
  final _addressController = TextEditingController(text: "Dakar, Sénégal");
  final _birthDateController = TextEditingController(text: "12/10/1995");
  final _genderController = TextEditingController(text: "Masculin");

  // Contact d'urgence
  final _emergencyNameController = TextEditingController(text: "Marie Fall");
  final _emergencyPhoneController = TextEditingController(text: "+221 70 987 65 43");

  // Contrôleurs pour la sécurité
  final _oldPasswordController = TextEditingController();
  final _newPasswordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  
  bool _obscureOld = true;
  bool _obscureNew = true;
  bool _obscureConfirm = true;
  bool _isEditing = false;
  bool _twoFactorEnabled = false;
  bool _showPasswordUpdate = false; // Pour basculer l'affichage des champs de mot de passe

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _addressController.dispose();
    _birthDateController.dispose();
    _genderController.dispose();
    _emergencyNameController.dispose();
    _emergencyPhoneController.dispose();
    _oldPasswordController.dispose();
    _newPasswordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  void _saveProfile() {
    setState(() => _isEditing = false);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Profil mis à jour avec succès !'), backgroundColor: Colors.green),
    );
  }

  void _updatePassword() {
    if (_oldPasswordController.text.isEmpty || _newPasswordController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Veuillez remplir les champs de mot de passe'), backgroundColor: Colors.orange),
      );
      return;
    }
    if (_newPasswordController.text != _confirmPasswordController.text) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Les nouveaux mots de passe ne correspondent pas'), backgroundColor: Colors.red),
      );
      return;
    }
    
    setState(() => _showPasswordUpdate = false);
    _oldPasswordController.clear();
    _newPasswordController.clear();
    _confirmPasswordController.clear();
    
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Mot de passe actualisé avec succès !'), backgroundColor: Colors.blue),
    );
  }

  void _forgotPassword() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Un lien de réinitialisation a été envoyé à votre email'),
        backgroundColor: Color(0xFF0D47A1),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFF),
      appBar: AppBar(
        title: const Text("Mon Profil", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
        backgroundColor: Colors.white,
        elevation: 0.5,
        foregroundColor: const Color(0xFF0D47A1),
        centerTitle: true,
        actions: [
          TextButton(
            onPressed: () {
              if (_isEditing) {
                _saveProfile();
              } else {
                setState(() => _isEditing = true);
              }
            },
            child: Text(
              _isEditing ? "VALIDER" : "MODIFIER",
              style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF0D47A1)),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        physics: const BouncingScrollPhysics(),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              _buildAvatarSection(),
              const SizedBox(height: 30),

              _buildSectionTitle("Informations Personnelles", Icons.person_outline),
              _buildCard([
                _buildField("Nom Complet", _nameController, Icons.badge_outlined),
                _buildField("Email", _emailController, Icons.email_outlined),
                _buildField("Téléphone", _phoneController, Icons.phone_outlined),
                _buildField("Localisation", _addressController, Icons.location_on_outlined),
                Row(
                  children: [
                    Expanded(child: _buildField("Date de naissance", _birthDateController, Icons.cake_outlined)),
                    const SizedBox(width: 10),
                    Expanded(child: _buildField("Sexe", _genderController, Icons.transgender_rounded)),
                  ],
                ),
              ]),
              
              const SizedBox(height: 25),

              _buildSectionTitle("Contact d'Urgence", Icons.contact_phone_outlined),
              _buildCard([
                _buildField("Nom du contact", _emergencyNameController, Icons.person_add_alt),
                _buildField("Téléphone d'urgence", _emergencyPhoneController, Icons.phone_callback),
              ]),

              const SizedBox(height: 25),

              _buildSectionTitle("Espace Sécurité", Icons.lock_outline),
              _buildSecurityCard(),
              
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAvatarSection() {
    return Center(
      child: Stack(
        alignment: Alignment.bottomRight,
        children: [
          Container(
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: Colors.white, width: 4),
              boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 8)],
            ),
            child: CircleAvatar(
              radius: 50,
              backgroundColor: Colors.blue.shade50,
              child: const Icon(Icons.person, size: 60, color: Color(0xFF0D47A1)),
            ),
          ),
          if (_isEditing)
            const CircleAvatar(
              radius: 16,
              backgroundColor: Color(0xFF0D47A1),
              child: Icon(Icons.camera_alt, size: 16, color: Colors.white),
            ),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title, IconData icon) {
    return Padding(
      padding: const EdgeInsets.only(left: 5, bottom: 10),
      child: Row(
        children: [
          Icon(icon, size: 20, color: const Color(0xFF0D47A1)),
          const SizedBox(width: 8),
          Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.black87)),
        ],
      ),
    );
  }

  Widget _buildCard(List<Widget> children) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 10, offset: const Offset(0, 4))],
      ),
      child: Column(children: children),
    );
  }

  Widget _buildField(String label, TextEditingController controller, IconData icon) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: TextFormField(
        controller: controller,
        enabled: _isEditing,
        style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
        decoration: InputDecoration(
          labelText: label,
          labelStyle: const TextStyle(fontSize: 13, color: Colors.grey),
          prefixIcon: Icon(icon, color: const Color(0xFF0D47A1), size: 20),
          isDense: true,
          filled: !_isEditing,
          fillColor: _isEditing ? Colors.transparent : Colors.grey.shade50,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide(color: Colors.grey.shade200)),
          enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide(color: Colors.grey.shade200)),
          disabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide(color: Colors.grey.shade100)),
        ),
      ),
    );
  }

  Widget _buildSecurityCard() {
    return _buildCard([
      Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Text("Double Authentification", style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
          Switch.adaptive(
            value: _twoFactorEnabled,
            onChanged: (val) => setState(() => _twoFactorEnabled = val),
            activeColor: const Color(0xFF0D47A1),
          ),
        ],
      ),
      const Divider(height: 30),
      if (!_showPasswordUpdate)
        SizedBox(
          width: double.infinity,
          child: OutlinedButton.icon(
            onPressed: () => setState(() => _showPasswordUpdate = true),
            icon: const Icon(Icons.password_rounded, size: 18),
            label: const Text("CHANGER LE MOT DE PASSE"),
            style: OutlinedButton.styleFrom(
              foregroundColor: const Color(0xFF0D47A1),
              side: const BorderSide(color: Color(0xFF0D47A1)),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            ),
          ),
        )
      else
        Column(
          children: [
            _buildPasswordField("Mot de passe actuel", _oldPasswordController, _obscureOld, () => setState(() => _obscureOld = !_obscureOld)),
            Align(
              alignment: Alignment.centerRight,
              child: TextButton(
                onPressed: _forgotPassword,
                child: const Text("Mot de passe oublié ?", style: TextStyle(fontSize: 12, color: Color(0xFF0D47A1))),
              ),
            ),
            const SizedBox(height: 5),
            _buildPasswordField("Nouveau mot de passe", _newPasswordController, _obscureNew, () => setState(() => _obscureNew = !_obscureNew)),
            const SizedBox(height: 12),
            _buildPasswordField("Confirmer nouveau mot de passe", _confirmPasswordController, _obscureConfirm, () => setState(() => _obscureConfirm = !_obscureConfirm)),
            const SizedBox(height: 20),
            Row(
              children: [
                Expanded(
                  child: TextButton(
                    onPressed: () => setState(() {
                      _showPasswordUpdate = false;
                      _oldPasswordController.clear();
                      _newPasswordController.clear();
                      _confirmPasswordController.clear();
                    }),
                    child: const Text("ANNULER", style: TextStyle(color: Colors.grey)),
                  ),
                ),
                Expanded(
                  child: ElevatedButton(
                    onPressed: _updatePassword,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF0D47A1),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      elevation: 0,
                    ),
                    child: const Text("ACTUALISER", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                  ),
                ),
              ],
            ),
          ],
        ),
    ]);
  }

  Widget _buildPasswordField(String label, TextEditingController controller, bool obscure, VoidCallback onToggle) {
    return TextFormField(
      controller: controller,
      obscureText: obscure,
      style: const TextStyle(fontSize: 14),
      decoration: InputDecoration(
        labelText: label,
        labelStyle: const TextStyle(fontSize: 13),
        prefixIcon: const Icon(Icons.lock_outline, size: 20),
        suffixIcon: IconButton(
          icon: Icon(obscure ? Icons.visibility_off : Icons.visibility, size: 18),
          onPressed: onToggle,
        ),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        isDense: true,
      ),
    );
  }
}
