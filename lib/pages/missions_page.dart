import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../services/api_service.dart';
import '../models/mission_model.dart';

class MissionsPage extends StatefulWidget {
  const MissionsPage({super.key});

  @override
  State<MissionsPage> createState() => _MissionsPageState();
}

class _MissionsPageState extends State<MissionsPage> {
  late Future<List<Mission>> _missions;
  final ApiService _apiService = ApiService();

  @override
  void initState() {
    super.initState();
    _missions = _apiService.getMissions();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Missions'),
        backgroundColor: const Color(0xFF1976D2),
      ),
      body: FutureBuilder<List<Mission>>(
        future: _missions,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.error, size: 48, color: Colors.red),
                  const SizedBox(height: 16),
                  Text('Error: ${snapshot.error}'),
                ],
              ),
            );
          }

          final missions = snapshot.data ?? [];

          if (missions.isEmpty) {
            return const Center(child: Text('No missions found'));
          }

          return ListView.builder(
            padding: const EdgeInsets.all(12),
            itemCount: missions.length,
            itemBuilder: (context, index) {
              final mission = missions[index];
              return Card(
                margin: const EdgeInsets.symmetric(vertical: 8),
                child: ListTile(
                  title: Text('Mission #${mission.numMission}'),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 6),
                      Text(
                        '${mission.objet}',
                        style: const TextStyle(fontSize: 12),
                      ),
                      Text(
                        'Destination: ${mission.designation}',
                        style: const TextStyle(fontSize: 12),
                      ),
                      Text(
                        'Date: ${mission.dateDepart} - ${mission.dateRetour}',
                        style: const TextStyle(fontSize: 11),
                      ),
                    ],
                  ),
                  trailing: Chip(
                    label: Text(mission.statut ?? 'N/A'),
                    backgroundColor: Colors.green.withValues(alpha: 0.3),
                  ),
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showAddMissionDialog(context),
        child: const Icon(Icons.add),
      ),
    );
  }

  void _showAddMissionDialog(BuildContext context) {
    final accompaniedController = TextEditingController();
    final destinationController = TextEditingController();
    final objectController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Add New Mission'),
        content: SingleChildScrollView(
          child: Column(
            children: [
              TextField(
                controller: accompaniedController,
                decoration: const InputDecoration(
                  labelText: 'Accompanied by',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: destinationController,
                decoration: const InputDecoration(
                  labelText: 'Destination',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: objectController,
                decoration: const InputDecoration(
                  labelText: 'Object/Purpose',
                  border: OutlineInputBorder(),
                ),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () async {
              try {
                final result = await _apiService.addMission(
                  accompagnateur: accompaniedController.text,
                  carburant: 'Diesel',
                  dateDepart: DateTime.now().toString().split(' ')[0],
                  heureDepart: '08',
                  minDepart: '00',
                  dateRetour: DateTime.now().toString().split(' ')[0],
                  heureRetour: '17',
                  minRetour: '00',
                  destination: destinationController.text,
                  etrange: 'Non',
                  marque: '',
                  nbCheveaux: '6 CV',
                  moyenTransport: 'Voiture de Service',
                  nbJour: 1,
                  objet: objectController.text,
                  matricule: '',
                );

                if (mounted) {
                  Navigator.pop(Get.context!);
                  ScaffoldMessenger.of(Get.context!).showSnackBar(
                    SnackBar(
                      content: Text(result['MSG'] ?? 'Mission added'),
                      backgroundColor: Colors.green,
                    ),
                  );
                  setState(() {
                    _missions = _apiService.getMissions();
                  });
                }
              } catch (e) {
                if (mounted) {
                  ScaffoldMessenger.of(Get.context!).showSnackBar(
                    SnackBar(content: Text('Error: $e')),
                  );
                }
              }
            },
            child: const Text('Add'),
          ),
        ],
      ),
    );
  }
}
