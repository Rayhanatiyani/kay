import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../services/api_service.dart';
import '../models/leave_model.dart';

class LeavesPage extends StatefulWidget {
  const LeavesPage({
    super.key,
    this.showAddDialogOnOpen = false,
    this.initialLibelle,
    this.initialDateDebut,
    this.initialDateFin,
    this.initialTtjourneDebut = 'tout',
    this.initialTtjourneFin = 'tout',
  });

  final bool showAddDialogOnOpen;
  final String? initialLibelle;
  final String? initialDateDebut;
  final String? initialDateFin;
  final String initialTtjourneDebut;
  final String initialTtjourneFin;

  @override
  State<LeavesPage> createState() => _LeavesPageState();
}

class _LeavesPageState extends State<LeavesPage> {
  Future<List<Leave>> _leavesFuture = Future.value([]);
  final ApiService _apiService = ApiService();
  String _filterStatus = 'Tous';
  bool _isLoading = true;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    _loadLeaves();
    if (widget.showAddDialogOnOpen) {
      // wait for first frame then show dialog with initial values
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _showAddLeaveDialog(
          context,
          initialLibelle: widget.initialLibelle ?? '',
          initialDateDebut: widget.initialDateDebut,
          initialDateFin: widget.initialDateFin,
          initialTtjourneDebut: widget.initialTtjourneDebut,
          initialTtjourneFin: widget.initialTtjourneFin,
        );
      });
    }
  }

  Future<void> _loadLeaves() async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      print('🔄 Début du chargement des congés...');
      final leaves = await _apiService.getMyLeaves();
      print('✅ ${leaves.length} congés chargés avec succès');
      
      // Debug: Afficher le premier congé
      if (leaves.isNotEmpty) {
        print('📋 Premier congé: ${leaves.first.toJson()}');
      }
      
      setState(() {
        _leavesFuture = Future.value(leaves);
        _isLoading = false;
      });
    } catch (e) {
      print('❌ Erreur lors du chargement: $e');
      setState(() {
        _errorMessage = e.toString();
        _isLoading = false;
        _leavesFuture = Future.value([]); // Liste vide en cas d'erreur
      });
    }
  }

  List<Leave> _filterLeaves(List<Leave> leaves) {
    if (_filterStatus == 'Tous') return leaves;
    return leaves.where((leave) => leave.statut == _filterStatus).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mes Congés'),
        backgroundColor: const Color(0xFF6C5CE7),
        foregroundColor: Colors.white,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Get.back(),
        ),
        actions: [
          if (_errorMessage != null)
            IconButton(
              icon: const Icon(Icons.error_outline, color: Colors.orange),
              onPressed: () {
                Get.defaultDialog(
                  title: 'Erreur',
                  middleText: _errorMessage!,
                  textConfirm: 'OK',
                  onConfirm: () => Get.back(),
                );
              },
              tooltip: 'Voir l\'erreur',
            ),
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: _loadLeaves,
            tooltip: 'Rafraîchir',
          ),
        ],
      ),
      body: Container(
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
        child: SafeArea(
          child: SizedBox.expand(
            child: _buildContent(),
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showAddLeaveDialog(context),
        backgroundColor: Colors.white,
        foregroundColor: const Color(0xFF6C5CE7),
        child: const Icon(Icons.add),
      ),
    );
  }

  Widget _buildContent() {
    if (_isLoading) {
      return _buildLoadingView();
    }

    if (_errorMessage != null) {
      return _buildErrorView(_errorMessage!);
    }

    return FutureBuilder<List<Leave>>(
      future: _leavesFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return _buildLoadingView();
        }

        if (snapshot.hasError) {
          return _buildErrorView(snapshot.error.toString());
        }

        final leaves = snapshot.data ?? [];
        final filteredLeaves = _filterLeaves(leaves);

        print('📊 Affichage: ${leaves.length} congés totaux, ${filteredLeaves.length} après filtrage');

        if (leaves.isEmpty) {
          return _buildEmptyView();
        }

        return Column(
          children: [
            // Filtres
            _buildFilterChips(),
            
            // Statistiques
            _buildStatsCards(leaves),
            
            // Liste
            Expanded(
              child: RefreshIndicator(
                onRefresh: () async {
                  await _loadLeaves();
                },
                backgroundColor: const Color(0xFF6C5CE7),
                color: Colors.white,
                child: ListView.builder(
                  padding: const EdgeInsets.all(12),
                  itemCount: filteredLeaves.length,
                  itemBuilder: (context, index) {
                    final leave = filteredLeaves[index];
                    return _buildLeaveCard(leave);
                  },
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildLoadingView() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const CircularProgressIndicator(
            valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
          ),
          const SizedBox(height: 20),
          const Text(
            'Chargement des congés...',
            style: TextStyle(
              color: Colors.white,
              fontSize: 16,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            'Connexion à: ${ApiService.baseUrl}',
            style: const TextStyle(
              color: Colors.white70,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildErrorView(String errorMessage) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.wifi_off,
              size: 80,
              color: Colors.white,
            ),
            const SizedBox(height: 20),
            const Text(
              'Impossible de charger les congés',
              style: TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 10),
            const Text(
              'Vérifiez votre connexion internet',
              style: TextStyle(
                color: Colors.white70,
                fontSize: 16,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Column(
                children: [
                  const Text(
                    'Détails de l\'erreur:',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    errorMessage,
                    style: const TextStyle(
                      color: Colors.white70,
                      fontSize: 12,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 30),
            ElevatedButton(
              onPressed: _loadLeaves,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: const Color(0xFF6C5CE7),
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 12,
                ),
              ),
              child: const Text('Réessayer'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyView() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(
            Icons.beach_access,
            size: 100,
            color: Colors.white,
          ),
          const SizedBox(height: 20),
          const Text(
            'Aucun congé trouvé',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 10),
          const Text(
            'Vous n\'avez pas encore demandé de congé',
            style: TextStyle(
              fontSize: 16,
              color: Colors.white70,
            ),
          ),
          const SizedBox(height: 30),
          ElevatedButton.icon(
            onPressed: () => _showAddLeaveDialog(context),
            icon: const Icon(Icons.add),
            label: const Text('Demander un congé'),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.white,
              foregroundColor: const Color(0xFF6C5CE7),
              padding: const EdgeInsets.symmetric(
                horizontal: 24,
                vertical: 12,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterChips() {
    final List<String> statusList = ['Tous', 'Demande', 'Validé', 'Rejeté', 'Annulé'];
    
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      child: Row(
        children: statusList.map((status) {
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4),
            child: FilterChip(
              label: Text(
                status,
                style: TextStyle(
                  color: _filterStatus == status ? Colors.white : Colors.black,
                ),
              ),
              selected: _filterStatus == status,
              onSelected: (selected) {
                setState(() {
                  _filterStatus = selected ? status : 'Tous';
                });
              },
              backgroundColor: Colors.white,
              selectedColor: const Color(0xFF6C5CE7),
              checkmarkColor: Colors.white,
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildStatsCards(List<Leave> leaves) {
    final total = leaves.length;
    final pending = leaves.where((l) => l.statut == 'Demande').length;
    final approved = leaves.where((l) => l.statut == 'Validé').length;
    final rejected = leaves.where((l) => l.statut == 'Rejeté').length;
    
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      child: Row(
        children: [
          Expanded(
            child: _StatCard(
              title: 'Total',
              value: total.toString(),
              color: Colors.blue,
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: _StatCard(
              title: 'En attente',
              value: pending.toString(),
              color: Colors.orange,
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: _StatCard(
              title: 'Approuvés',
              value: approved.toString(),
              color: Colors.green,
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: _StatCard(
              title: 'Rejetés',
              value: rejected.toString(),
              color: Colors.red,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLeaveCard(Leave leave) {
    return Card(
      elevation: 4,
      margin: const EdgeInsets.symmetric(vertical: 8),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: InkWell(
        onTap: () => _showLeaveDetails(context, leave),
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      leave.typeConge,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  Chip(
                    label: Text(
                      leave.statut,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    backgroundColor: _getStatusColor(leave.statut),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  const Icon(Icons.calendar_today, size: 16, color: Colors.grey),
                  const SizedBox(width: 8),
                  Text(
                    '${_formatDate(leave.dateDebut)} - ${_formatDate(leave.dateFin)}',
                    style: const TextStyle(fontSize: 14),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  const Icon(Icons.timelapse, size: 16, color: Colors.grey),
                  const SizedBox(width: 8),
                  Text(
                    '${leave.nbJourOuvrable} jour(s)',
                    style: const TextStyle(fontSize: 14),
                  ),
                  const Spacer(),
                  if (leave.libelle.isNotEmpty)
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.grey[100],
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        leave.libelle,
                        style: const TextStyle(
                          fontSize: 12,
                          color: Colors.grey,
                        ),
                      ),
                    ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Color _getStatusColor(String status) {
    switch (status) {
      case 'Validé':
        return Colors.green;
      case 'Rejeté':
        return Colors.red;
      case 'Demande':
        return Colors.orange;
      case 'Annulé':
        return Colors.grey;
      default:
        return Colors.blue;
    }
  }

  String _formatDate(String date) {
    if (date.isEmpty) return 'N/A';
    return date;
  }

  void _showLeaveDetails(BuildContext context, Leave leave) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Container(
                    width: 60,
                    height: 4,
                    decoration: BoxDecoration(
                      color: Colors.grey[300],
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      leave.typeConge,
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Chip(
                      label: Text(
                        leave.statut,
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      backgroundColor: _getStatusColor(leave.statut),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                _buildDetailRow(
                  icon: Icons.calendar_today,
                  title: 'Période',
                  value: '${_formatDate(leave.dateDebut)} - ${_formatDate(leave.dateFin)}',
                ),
                _buildDetailRow(
                  icon: Icons.timelapse,
                  title: 'Durée',
                  value: '${leave.nbJourOuvrable} jour(s)',
                ),
                _buildDetailRow(
                  icon: Icons.calendar_view_day,
                  title: 'Année',
                  value: leave.annee,
                ),
                if (leave.libelle.isNotEmpty)
                  _buildDetailRow(
                    icon: Icons.description,
                    title: 'Motif',
                    value: leave.libelle,
                  ),
                const SizedBox(height: 30),
                if (leave.statut == 'Demande')
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                        Get.back();
                        _showCancelLeaveDialog(leave);
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red,
                        padding: const EdgeInsets.symmetric(vertical: 15),
                      ),
                      child: const Text(
                        'Annuler la demande',
                        style: TextStyle(fontSize: 16),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildDetailRow({
    required IconData icon,
    required String title,
    required String value,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: const Color(0xFF6C5CE7)),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 14,
                    color: Colors.grey,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _showAddLeaveDialog(
    BuildContext context, {
    String initialLibelle = '',
    String? initialDateDebut,
    String? initialDateFin,
    String initialTtjourneDebut = 'tout',
    String initialTtjourneFin = 'tout',
  }) {
    final dateDebutController = TextEditingController(text: initialDateDebut ?? '');
    final dateFinController = TextEditingController(text: initialDateFin ?? '');
    final libelleController = TextEditingController(text: initialLibelle);
    
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Nouveau congé'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const SizedBox(height: 12),
              TextFormField(
                controller: dateDebutController,
                decoration: const InputDecoration(
                  labelText: 'Date de début (jj/mm/aaaa)',
                  border: OutlineInputBorder(),
                  suffixIcon: Icon(Icons.calendar_today),
                ),
                readOnly: true,
                onTap: () => _selectDate(context, dateDebutController),
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: dateFinController,
                decoration: const InputDecoration(
                  labelText: 'Date de fin (jj/mm/aaaa)',
                  border: OutlineInputBorder(),
                  suffixIcon: Icon(Icons.calendar_today),
                ),
                readOnly: true,
                onTap: () => _selectDate(context, dateFinController),
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: libelleController,
                maxLines: 3,
                decoration: const InputDecoration(
                  labelText: 'Motif (optionnel)',
                  border: OutlineInputBorder(),
                  alignLabelWithHint: true,
                ),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Annuler'),
          ),
          ElevatedButton(
            onPressed: () async {
              if (dateDebutController.text.isEmpty || dateFinController.text.isEmpty) {
                Get.snackbar(
                  'Erreur',
                  'Veuillez remplir toutes les dates',
                  backgroundColor: Colors.red,
                  colorText: Colors.white,
                );
                return;
              }

              try {
                final result = await _apiService.addLeave(
                  dateDebut: dateDebutController.text,
                  dateFin: dateFinController.text,
                  libelle: libelleController.text,
                );

                if (context.mounted) {
                  Navigator.pop(context);
                  final message = result['MSG'] ?? 'Congé ajouté avec succès';
                  
                  Get.snackbar(
                    result.containsKey('error') ? 'Erreur' : 'Succès',
                    message,
                    backgroundColor: result.containsKey('error') ? Colors.red : Colors.green,
                    colorText: Colors.white,
                  );
                  
                  if (!result.containsKey('error')) {
                    _loadLeaves();
                  }
                }
              } catch (e) {
                Get.snackbar(
                  'Erreur',
                  'Erreur: $e',
                  backgroundColor: Colors.red,
                  colorText: Colors.white,
                );
              }
            },
            child: const Text('Ajouter'),
          ),
        ],
      ),
    );
  }

  Future<void> _selectDate(
    BuildContext context,
    TextEditingController controller,
  ) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    
    if (picked != null && context.mounted) {
      controller.text = "${picked.day.toString().padLeft(2, '0')}/${picked.month.toString().padLeft(2, '0')}/${picked.year}";
    }
  }

  void _showCancelLeaveDialog(Leave leave) {
    showDialog(
      context: context,
      builder: (context) => SimpleDialog(
        title: const Text('Annuler la demande'),
        children: [
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 24),
            child: Text('Êtes-vous sûr de vouloir annuler cette demande de congé ?'),
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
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
              const SizedBox(width: 8),
              // Bouton de confirmation
              SimpleDialogOption(
                onPressed: () async {
                  try {
                    Navigator.pop(context);
                    
                    
                    Get.snackbar(
                      'Information',
                      'Fonction d\'annulation à implémenter',
                      backgroundColor: Colors.orange,
                      colorText: Colors.white,
                    );
                    
                    _loadLeaves();
                  } catch (e) {
                    Get.snackbar(
                      'Erreur',
                      'Erreur: $e',
                      backgroundColor: Colors.red,
                      colorText: Colors.white,
                    );
                  }
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  decoration: BoxDecoration(
                    color: Colors.red,
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: const Text(
                    'Oui, annuler',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final String title;
  final String value;
  final Color color;

  const _StatCard({
    required this.title,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(
                fontSize: 12,
                color: Colors.grey,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              value,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }
}