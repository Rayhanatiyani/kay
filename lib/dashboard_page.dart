import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'login_page.dart';
import 'pages/leaves_page.dart'; // Import de la page des congés
import 'pages/exit_requests_page.dart';
import 'pages/payroll_page.dart';
import 'pages/complaints_page.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  // Variable pour simuler une photo
  bool _hasPhoto = false;

  // Liste de tous les boutons - initialisée dans initState
  late List<DashboardButton> _buttons;

  @override
  void initState() {
    super.initState();
    _initializeButtons();
  }

  void _initializeButtons() {
    _buttons = [
      DashboardButton(
        title: 'Demander congé',
        subtitle: 'Ajouter une demande de congé',
        color: const Color(0xFF6C5CE7),
        icon: Icons.beach_access,
        onPressed: (context) => Get.to(() => LeavesPage(
              showAddDialogOnOpen: true,
              initialLibelle: '',
              initialDateDebut: '05/10/2023',
              initialDateFin: '07/10/2023',
              initialTtjourneDebut: 'tout',
              initialTtjourneFin: 'tout',
            )),
      ),
      DashboardButton(
        title: 'Demande sortie',
        subtitle: 'Ajouter une demande de sortie',
        color: const Color(0xFFFF6B9A),
        icon: Icons.exit_to_app,
        onPressed: (context) => Get.to(() => const ExitRequestsPage()),
      ),
      DashboardButton(
        title: 'Demande attestation',
        subtitle: 'Ajouter une attestation',
        color: const Color(0xFF6C5CE7),
        icon: Icons.assignment,
        onPressed: (context) => Get.to(() => const PayrollPage()),
      ),
      DashboardButton(
        title: 'Réclamation',
        subtitle: 'Ajouter une réclamation',
        color: const Color(0xFFFF6B9A),
        icon: Icons.report,
        onPressed: (context) => Get.to(() => const ComplaintsPage()),
      ),
    ];
  }

  // Simuler la prise de photo
  void _simulerPrisePhoto() {
    setState(() {
      _hasPhoto = true;
    });
  }

  // Simuler le choix depuis les fichiers
  void _simulerChoixFichiers() {
    setState(() {
      _hasPhoto = true;
    });
  }

  // Afficher un message
  void _montrerMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: const Color(0xFF6C5CE7),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  // Helper methods removed: navigation and dialogs are now handled inline from buttons.

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Tableau de Bord',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 24,
            color: Color.fromARGB(255, 255, 255, 255),
          ),
        ),
        centerTitle: true,
        backgroundColor: const Color(0xFF6C5CE7),
        foregroundColor: const Color.fromARGB(255, 125, 84, 163),
        elevation: 0,
        leading: _buildProfilePhoto(), // Photo simple
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const LoginPage()),
              );
            },
            tooltip: 'Déconnexion',
          ),
        ],
      ),
      body: Stack(
        children: [
          // Gradient background
          Positioned.fill(
            child: Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Color(0xFF6C5CE7),
                    Color(0xFFFF6B9A),
                  ],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
              ),
            ),
          ),
          // Content
          SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const SizedBox(height: 8),

                  // Titre
                  Container(
                    padding: const EdgeInsets.symmetric(vertical: 20),
                    child: const Text(
                      'Tableau de Bord',
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),

                  const SizedBox(height: 10),

                  // Grille de 6 boutons (2 colonnes, 3 lignes)
                  GridView.count(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    crossAxisCount: 2,
                    crossAxisSpacing: 16.0,
                    mainAxisSpacing: 16.0,
                    childAspectRatio: 1.2,
                    children: List.generate(_buttons.length, (index) {
                      return _buildDashboardButton(
                        button: _buttons[index],
                      );
                    }),
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Widget pour la photo de profil simple
  Widget _buildProfilePhoto() {
    return GestureDetector(
      onTap: () {
        // Menu simple sans couleurs
        showDialog(
          context: context,
          builder: (context) => SimpleDialog(
            title: const Text('Photo de profil'),
            children: [
              // Option Camera
              SimpleDialogOption(
                onPressed: () {
                  Navigator.pop(context);
                  _simulerPrisePhoto();
                  _montrerMessage('Photo prise');
                },
                child: const Row(
                  children: [
                    Icon(Icons.camera_alt),
                    SizedBox(width: 12),
                    Text('Prendre une photo'),
                  ],
                ),
              ),
              // Option Galerie
              SimpleDialogOption(
                onPressed: () {
                  Navigator.pop(context);
                  _simulerChoixFichiers();
                  _montrerMessage('Photo choisie');
                },
                child: const Row(
                  children: [
                    Icon(Icons.photo_library),
                    SizedBox(width: 12),
                    Text('Choisir depuis les fichiers'),
                  ],
                ),
              ),
              // Bouton Annuler
              SimpleDialogOption(
                onPressed: () {
                  Navigator.pop(context);
                },
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Text('Annuler'),
                  ],
                ),
              ),
            ],
          ),
        );
      },
      child: Container(
        margin: const EdgeInsets.all(8),
        child: CircleAvatar(
          radius: 22,
          backgroundColor: Colors.white,
          child: _hasPhoto
              ? const Icon(
                  Icons.person,
                  color: Color(0xFF6C5CE7),
                  size: 28,
                )
              : const Icon(
                  Icons.add_a_photo,
                  color: Color(0xFF6C5CE7),
                  size: 28,
                ),
        ),
      ),
    );
  }

  // Widget bouton de dashboard
  Widget _buildDashboardButton({
    required DashboardButton button,
  }) {
    return Card(
      elevation: 6,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          color: button.color,
          border: Border.all(
            color: button.color,
            width: 2,
          ),
        ),
        child: InkWell(
          onTap: () {
            // Snackbar de feedback
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text('${button.title} appuyé !'),
                backgroundColor: const Color(0xFF6C5CE7),
                duration: const Duration(seconds: 1),
                behavior: SnackBarBehavior.floating,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            );
            
            // Exécuter l'action spécifique du bouton
            button.onPressed(context);
          },
          borderRadius: BorderRadius.circular(16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                button.icon,
                size: 40,
                color: Colors.white,
              ),
              const SizedBox(height: 12),
              Text(
                button.title,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 8),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                child: Text(
                  button.subtitle,
                  style: const TextStyle(
                    fontSize: 12,
                    color: Colors.white,
                    fontWeight: FontWeight.w500,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// Classe pour représenter un bouton de dashboard
class DashboardButton {
  final String title;
  final String subtitle;
  final Color color;
  final IconData icon;
  final Function(BuildContext) onPressed; // Callback pour l'action

  DashboardButton({
    required this.title,
    required this.subtitle,
    required this.color,
    required this.icon,
    required this.onPressed,
  });
}