import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../services/api_service.dart';
import '../models/complaint_model.dart';

class ComplaintsPage extends StatefulWidget {
  const ComplaintsPage({super.key});

  @override
  State<ComplaintsPage> createState() => _ComplaintsPageState();
}

class _ComplaintsPageState extends State<ComplaintsPage> {
  late Future<List<Complaint>> _complaints;
  final ApiService _apiService = ApiService();

  @override
  void initState() {
    super.initState();
    _complaints = _apiService.getComplaints();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Complaints'),
        backgroundColor: const Color(0xFF1976D2),
      ),
      body: FutureBuilder<List<Complaint>>(
        future: _complaints,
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

          final complaints = snapshot.data ?? [];

          if (complaints.isEmpty) {
            return const Center(child: Text('No complaints'));
          }

          return ListView.builder(
            padding: const EdgeInsets.all(12),
            itemCount: complaints.length,
            itemBuilder: (context, index) {
              final complaint = complaints[index];
              return Card(
                margin: const EdgeInsets.symmetric(vertical: 8),
                child: ListTile(
                  title: Text(complaint.libelle ?? 'Complaint'),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 6),
                      Text(
                        'Type: ${complaint.type}',
                        style: const TextStyle(fontSize: 12),
                      ),
                      Text(
                        'Submitted: ${complaint.dateReclamation}',
                        style: const TextStyle(fontSize: 12),
                      ),
                      if (complaint.dateTraitement != null &&
                          complaint.dateTraitement != 'En cours...')
                        Text(
                          'Resolved: ${complaint.dateTraitement}',
                          style: const TextStyle(fontSize: 12),
                        ),
                    ],
                  ),
                  trailing: Chip(
                    label: Text(complaint.statut ?? 'N/A'),
                    backgroundColor: _getStatusColor(complaint.statut),
                  ),
                  onTap: () => _showComplaintDetails(complaint),
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showAddComplaintDialog(context),
        child: const Icon(Icons.add),
      ),
    );
  }

  Color _getStatusColor(String? status) {
    switch (status) {
      case 'Traitée':
        return Colors.green.withValues(alpha: 0.3);
      case 'En cours':
        return Colors.orange.withValues(alpha: 0.3);
      default:
        return Colors.blue.withValues(alpha: 0.3);
    }
  }

  void _showComplaintDetails(Complaint complaint) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Complaint Details'),
        content: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('Subject: ${complaint.libelle}', style: const TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              Text('Details:\n${complaint.reclamation}'),
              const SizedBox(height: 12),
              Text('Type: ${complaint.type}'),
              Text('Status: ${complaint.statut}'),
              Text('Submitted: ${complaint.dateReclamation}'),
              if (complaint.dateTraitement != null)
                Text('Treated: ${complaint.dateTraitement}'),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  void _showAddComplaintDialog(BuildContext context) {
    final complaintController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Submit a Complaint'),
        content: TextField(
          controller: complaintController,
          maxLines: 5,
          decoration: const InputDecoration(
            labelText: 'Your complaint',
            border: OutlineInputBorder(),
            hintText: 'Describe your complaint in detail...',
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
                await _apiService.addComplaint(complaintController.text);

                if (mounted) {
                  Navigator.pop(Get.context!);
                  ScaffoldMessenger.of(Get.context!).showSnackBar(
                    const SnackBar(
                      content: Text('Complaint submitted'),
                      backgroundColor: Colors.green,
                    ),
                  );
                  setState(() {
                    _complaints = _apiService.getComplaints();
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
