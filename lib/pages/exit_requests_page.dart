import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../services/api_service.dart';
import '../models/exit_request_model.dart';

class ExitRequestsPage extends StatefulWidget {
  const ExitRequestsPage({super.key});

  @override
  State<ExitRequestsPage> createState() => _ExitRequestsPageState();
}

class _ExitRequestsPageState extends State<ExitRequestsPage> {
  late Future<List<ExitRequest>> _exitRequests;
  final ApiService _apiService = ApiService();

  @override
  void initState() {
    super.initState();
    _exitRequests = _apiService.getExitRequests();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Exit Requests'),
        backgroundColor: const Color(0xFF1976D2),
      ),
      body: FutureBuilder<List<ExitRequest>>(
        future: _exitRequests,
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

          final requests = snapshot.data ?? [];

          if (requests.isEmpty) {
            return const Center(child: Text('No exit requests'));
          }

          return ListView.builder(
            padding: const EdgeInsets.all(12),
            itemCount: requests.length,
            itemBuilder: (context, index) {
              final request = requests[index];
              return Card(
                margin: const EdgeInsets.symmetric(vertical: 8),
                child: ListTile(
                  title: Text(request.libelle ?? 'Exit Request'),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 6),
                      Text(
                        'Date: ${request.dateSortie}',
                        style: const TextStyle(fontSize: 12),
                      ),
                      Text(
                        'Time: ${request.heureSortieDebut} - ${request.heureSortieFin}',
                        style: const TextStyle(fontSize: 12),
                      ),
                    ],
                  ),
                  trailing: Chip(
                    label: Text(request.statut ?? 'N/A'),
                    backgroundColor: _getStatusColor(request.statut),
                  ),
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showAddExitRequestDialog(context),
        child: const Icon(Icons.add),
      ),
    );
  }

  Color _getStatusColor(String? status) {
    switch (status) {
      case 'Validé':
        return const Color.fromARGB(255, 46, 99, 50).withValues(alpha: 0.3);
      case 'Rejeté':
        return Colors.red.withValues(alpha: 0.3);
      case 'Demande':
        return Colors.orange.withValues(alpha: 0.3);
      default:
        return Colors.blue.withValues(alpha: 0.3);
    }
  }

  void _showAddExitRequestDialog(BuildContext context) {
    final libelleController = TextEditingController();
    final dateController = TextEditingController();
    final heureDebutController = TextEditingController();
    final heureFinController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Request Exit'),
        content: SingleChildScrollView(
          child: Column(
            children: [
              TextField(
                controller: libelleController,
                decoration: const InputDecoration(
                  labelText: 'Purpose/Description',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: dateController,
                decoration: const InputDecoration(
                  labelText: 'Date (dd/mm/yyyy)',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: heureDebutController,
                decoration: const InputDecoration(
                  labelText: 'Start Time (HH:mm)',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: heureFinController,
                decoration: const InputDecoration(
                  labelText: 'End Time (HH:mm)',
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
                final result = await _apiService.addExitRequest(
                  libelle: libelleController.text,
                  dateSortie: dateController.text,
                  heureDebut: heureDebutController.text,
                  heureFin: heureFinController.text,
                );

                if (mounted) {
                  Navigator.pop(Get.context!);
                  ScaffoldMessenger.of(Get.context!).showSnackBar(
                    SnackBar(
                      content: Text(result['MSG'] ?? 'Exit request submitted'),
                      backgroundColor: Colors.green,
                    ),
                  );
                  setState(() {
                    _exitRequests = _apiService.getExitRequests();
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
            child: const Text('Submit'),
          ),
        ],
      ),
    );
  }
}
