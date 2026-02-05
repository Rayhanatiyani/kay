import 'package:flutter/material.dart';
import '../services/api_service.dart';
import '../models/payslip_model.dart';

class PayrollPage extends StatefulWidget {
  const PayrollPage({super.key});

  @override
  State<PayrollPage> createState() => _PayrollPageState();
}

class _PayrollPageState extends State<PayrollPage> {
  late Future<List<Payslip>> _payslips;
  final ApiService _apiService = ApiService();

  @override
  void initState() {
    super.initState();
    _payslips = _apiService.getPayslips();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Payroll'),
        backgroundColor: const Color(0xFF1976D2),
      ),
      body: FutureBuilder<List<Payslip>>(
        future: _payslips,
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

          final payslips = snapshot.data ?? [];

          if (payslips.isEmpty) {
            return const Center(child: Text('No payslips found'));
          }

          return ListView.builder(
            padding: const EdgeInsets.all(12),
            itemCount: payslips.length,
            itemBuilder: (context, index) {
              final payslip = payslips[index];
              return Card(
                margin: const EdgeInsets.symmetric(vertical: 8),
                elevation: 4,
                child: ListTile(
                  title: Text(
                    'Payslip: ${payslip.dateDebut}',
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 8),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text('Net Pay:'),
                          Text(
                            '\$${payslip.netPaye?.toStringAsFixed(2) ?? 'N/A'}',
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Colors.green,
                              fontSize: 14,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Payment Method: ${payslip.modePaie}',
                        style: const TextStyle(fontSize: 12),
                      ),
                      Text(
                        'Bank: ${payslip.banque}',
                        style: const TextStyle(fontSize: 12),
                      ),
                      Text(
                        'Account: ****${payslip.numCompte?.substring(payslip.numCompte!.length - 4)}',
                        style: const TextStyle(fontSize: 12),
                      ),
                    ],
                  ),
                  trailing: ElevatedButton(
                    onPressed: () {
                      _showPayslipDetails(payslip);
                    },
                    child: const Text('View'),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }

  void _showPayslipDetails(Payslip payslip) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Payslip Details - ${payslip.dateDebut}'),
        content: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              _buildDetailRow('Period Start:', payslip.dateDebut ?? 'N/A'),
              _buildDetailRow('Period End:', payslip.dateFin ?? 'N/A'),
              const Divider(),
              _buildDetailRow(
                'Net Pay:',
                '\$${payslip.netPaye?.toStringAsFixed(2) ?? 'N/A'}',
                isHighlight: true,
              ),
              const Divider(),
              _buildDetailRow('Payment Method:', payslip.modePaie ?? 'N/A'),
              _buildDetailRow('Bank:', payslip.banque ?? 'N/A'),
              _buildDetailRow('Account:', payslip.numCompte ?? 'N/A'),
              _buildDetailRow('Encrypted ID:', payslip.encryptedId ?? 'N/A'),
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

  Widget _buildDetailRow(String label, String value, {bool isHighlight = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              fontWeight: FontWeight.w500,
              color: isHighlight ? Colors.green : Colors.black87,
            ),
          ),
          Flexible(
            child: Text(
              value,
              textAlign: TextAlign.right,
              style: TextStyle(
                fontWeight: isHighlight ? FontWeight.bold : FontWeight.normal,
                color: isHighlight ? Colors.green : Colors.black54,
                fontSize: isHighlight ? 14 : 12,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
