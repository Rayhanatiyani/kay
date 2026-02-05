import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../services/api_service.dart';
import '../models/planning_model.dart';

class PlanningPage extends StatefulWidget {
  const PlanningPage({super.key});

  @override
  State<PlanningPage> createState() => _PlanningPageState();
}

class _PlanningPageState extends State<PlanningPage> {
  late Future<List<Planning>> _plannings;
  final ApiService _apiService = ApiService();

  @override
  void initState() {
    super.initState();
    _plannings = _apiService.getPlannings();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Planning / Schedule'),
        backgroundColor: const Color(0xFF1976D2),
      ),
      body: FutureBuilder<List<Planning>>(
        future: _plannings,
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

          final plannings = snapshot.data ?? [];

          if (plannings.isEmpty) {
            return const Center(child: Text('No plannings'));
          }

          return ListView.builder(
            padding: const EdgeInsets.all(12),
            itemCount: plannings.length,
            itemBuilder: (context, index) {
              final planning = plannings[index];
              return Card(
                margin: const EdgeInsets.symmetric(vertical: 8),
                child: ListTile(
                  title: Text(planning.objet ?? 'Planning'),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 6),
                      Text(
                        'Type: ${planning.typePlanning}',
                        style: const TextStyle(fontSize: 12),
                      ),
                      Text(
                        'Employee: ${planning.employe}',
                        style: const TextStyle(fontSize: 12),
                      ),
                      Text(
                        'Scheduled: ${planning.datePrevu}',
                        style: const TextStyle(fontSize: 12),
                      ),
                      if (planning.dateRealise != null &&
                          planning.dateRealise!.isNotEmpty)
                        Text(
                          'Executed: ${planning.dateRealise}',
                          style: const TextStyle(fontSize: 12),
                        ),
                    ],
                  ),
                  trailing: Chip(
                    label: Text(planning.getStatusLabel()),
                    backgroundColor: _getStatusColor(planning.statut),
                  ),
                  onTap: () => _showPlanningActions(planning),
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showAddPlanningDialog(context),
        child: const Icon(Icons.add),
      ),
    );
  }

  Color _getStatusColor(String? status) {
    switch (status) {
      case '8':
        return Colors.blue.withValues(alpha: 0.3);
      case '21':
        return Colors.red.withValues(alpha: 0.3);
      case '25':
        return Colors.green.withValues(alpha: 0.3);
      case '26':
        return Colors.orange.withValues(alpha: 0.3);
      default:
        return Colors.grey.withValues(alpha: 0.3);
    }
  }

  void _showPlanningActions(Planning planning) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Planning Actions'),
        content: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Object: ${planning.objet}'),
            const SizedBox(height: 8),
            Text('Status: ${planning.getStatusLabel()}'),
            Text('Scheduled: ${planning.datePrevu}'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
          if (planning.statut == '8')
            ElevatedButton(
              onPressed: () async {
                try {
                  await _apiService.executePlanning(
                    planning.id ?? 0,
                    'PV de visite',
                  );
                  if (mounted) {
                    Navigator.pop(Get.context!);
                    ScaffoldMessenger.of(Get.context!).showSnackBar(
                      const SnackBar(
                        content: Text('Planning executed'),
                        backgroundColor: Colors.green,
                      ),
                    );
                    setState(() {
                      _plannings = _apiService.getPlannings();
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
              child: const Text('Execute'),
            ),
        ],
      ),
    );
  }

  void _showAddPlanningDialog(BuildContext context) {
    final clientController = TextEditingController();
    final objetController = TextEditingController();
    final dateController = TextEditingController();
    String? selectedType;

    showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setState) => AlertDialog(
          title: const Text('Add Planning'),
          content: SingleChildScrollView(
            child: Column(
              children: [
                FutureBuilder<List<PlanningType>>(
                  future: _apiService.getPlanningTypes(),
                  builder: (context, snapshot) {
                    if (!snapshot.hasData) {
                      return const CircularProgressIndicator();
                    }
                    final types = snapshot.data ?? [];
                    return DropdownButton<String>(
                      value: selectedType,
                      hint: const Text('Select Planning Type'),
                      isExpanded: true,
                      items: types
                          .map((type) => DropdownMenuItem(
                                value: type.id.toString(),
                                child: Text(type.libelle ?? ''),
                              ))
                          .toList(),
                      onChanged: (value) {
                        setState(() => selectedType = value);
                      },
                    );
                  },
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: clientController,
                  decoration: const InputDecoration(
                    labelText: 'Client Name',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: objetController,
                  decoration: const InputDecoration(
                    labelText: 'Object/Purpose',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: dateController,
                  decoration: const InputDecoration(
                    labelText: 'Scheduled Date (dd/mm/yyyy HH:mm)',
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
                if (selectedType == null) {
                  ScaffoldMessenger.of(Get.context!).showSnackBar(
                    const SnackBar(
                      content: Text('Please select a planning type'),
                    ),
                  );
                  return;
                }

                try {
                  await _apiService.addPlanning(
                    idTypeVisite: selectedType!,
                    client: clientController.text,
                    objet: objetController.text,
                    datePrevu: dateController.text,
                  );

                  if (mounted) {
                    Navigator.pop(Get.context!);
                    ScaffoldMessenger.of(Get.context!).showSnackBar(
                      const SnackBar(
                        content: Text('Planning added'),
                        backgroundColor: Colors.green,
                      ),
                    );
                    setState(() {
                      _plannings = _apiService.getPlannings();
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
      ),
    );
  }
}
