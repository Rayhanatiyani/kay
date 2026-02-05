import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../services/api_service.dart';
import '../models/loan_model.dart';

class LoansPage extends StatefulWidget {
  const LoansPage({super.key});

  @override
  State<LoansPage> createState() => _LoansPageState();
}

class _LoansPageState extends State<LoansPage> {
  late Future<List<LoanDetail>> _loans;
  final ApiService _apiService = ApiService();
  int _selectedTabIndex = 0;

  @override
  void initState() {
    super.initState();
    _loans = _apiService.getLoans();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Loans'),
        backgroundColor: const Color(0xFF1976D2),
      ),
      body: Column(
        children: [
          // Tab buttons
          Container(
            color: Colors.grey[100],
            child: Row(
              children: [
                Expanded(
                  child: GestureDetector(
                    onTap: () => setState(() => _selectedTabIndex = 0),
                    child: Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        border: Border(
                          bottom: BorderSide(
                            color: _selectedTabIndex == 0
                                ? const Color(0xFF1976D2)
                                : Colors.transparent,
                            width: 3,
                          ),
                        ),
                      ),
                      child: Text(
                        'My Loans',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: _selectedTabIndex == 0
                              ? const Color(0xFF1976D2)
                              : Colors.grey,
                        ),
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: GestureDetector(
                    onTap: () => setState(() => _selectedTabIndex = 1),
                    child: Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        border: Border(
                          bottom: BorderSide(
                            color: _selectedTabIndex == 1
                                ? const Color(0xFF1976D2)
                                : Colors.transparent,
                            width: 3,
                          ),
                        ),
                      ),
                      child: Text(
                        'Loan Requests',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: _selectedTabIndex == 1
                              ? const Color(0xFF1976D2)
                              : Colors.grey,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          // Tab content
          Expanded(
            child: _selectedTabIndex == 0
                ? _buildLoansTab()
                : _buildLoanRequestsTab(),
          ),
        ],
      ),
      floatingActionButton: _selectedTabIndex == 1
          ? FloatingActionButton(
              onPressed: () => _showAddLoanRequestDialog(context),
              child: const Icon(Icons.add),
            )
          : null,
    );
  }

  Widget _buildLoansTab() {
    return FutureBuilder<List<LoanDetail>>(
      future: _loans,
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

        final loans = snapshot.data ?? [];

        if (loans.isEmpty) {
          return const Center(child: Text('No loans found'));
        }

        return ListView.builder(
          padding: const EdgeInsets.all(12),
          itemCount: loans.length,
          itemBuilder: (context, index) {
            final loan = loans[index];
            return Card(
              margin: const EdgeInsets.symmetric(vertical: 8),
              child: ListTile(
                title: Text(loan.description ?? 'N/A'),
                subtitle: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 6),
                    Text(
                      'Amount: \$${loan.montant}',
                      style: const TextStyle(fontSize: 12),
                    ),
                    Text(
                      'Monthly: \$${loan.montantEcheance}',
                      style: const TextStyle(fontSize: 12),
                    ),
                    Text(
                      'Installments: ${loan.nbEcheance}',
                      style: const TextStyle(fontSize: 12),
                    ),
                  ],
                ),
                trailing: Chip(
                  label: Text(loan.statut ?? 'N/A'),
                  backgroundColor: Colors.blue.withValues(alpha: 0.3),
                ),
                onTap: () => _showLoanDetails(loan),
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildLoanRequestsTab() {
    return FutureBuilder<List<Loan>>(
      future: _apiService.getLoanRequests(),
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
          return const Center(child: Text('No loan requests found'));
        }

        return ListView.builder(
          padding: const EdgeInsets.all(12),
          itemCount: requests.length,
          itemBuilder: (context, index) {
            final request = requests[index];
            return Card(
              margin: const EdgeInsets.symmetric(vertical: 8),
              child: ListTile(
                title: Text('Request - \$${request.montant}'),
                subtitle: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 6),
                    Text(
                      'Created: ${request.dateCreation}',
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
    );
  }

  Color _getStatusColor(String? status) {
    switch (status) {
      case 'Validé':
        return Colors.green.withValues(alpha: 0.3);
      case 'Rejeté':
        return Colors.red.withValues(alpha: 0.3);
      case 'Demande':
        return Colors.orange.withValues(alpha: 0.3);
      default:
        return Colors.blue.withValues(alpha: 0.3);
    }
  }

  void _showLoanDetails(LoanDetail loan) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(loan.description ?? 'Loan Details'),
        content: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Amount: \$${loan.montant}'),
            Text('Monthly Payment: \$${loan.montantEcheance}'),
            Text('Installments: ${loan.nbEcheance}'),
            Text('Start Date: ${loan.dateDebut}'),
            Text('End Date: ${loan.dateFin}'),
            Text('Status: ${loan.statut}'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
          ElevatedButton(
            onPressed: () async {
              try {
                final amortizations = await _apiService
                    .getLoanAmortization(loan.encryptedId ?? '');
                if (mounted) {
                  Navigator.pop(Get.context!);
                  _showAmortizationTable(amortizations);
                }
              } catch (e) {
                if (mounted) {
                  ScaffoldMessenger.of(Get.context!).showSnackBar(
                    SnackBar(content: Text('Error: $e')),
                  );
                }
              }
            },
            child: const Text('View Amortization'),
          ),
        ],
      ),
    );
  }

  void _showAmortizationTable(List<LoanAmortization> amortizations) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Amortization Table'),
        content: SingleChildScrollView(
          child: DataTable(
            columns: const [
              DataColumn(label: Text('Installment')),
              DataColumn(label: Text('Date')),
              DataColumn(label: Text('Amount')),
              DataColumn(label: Text('Balance')),
            ],
            rows: amortizations
                .map(
                  (a) => DataRow(
                    cells: [
                      DataCell(Text('${a.numEcheance}')),
                      DataCell(Text(a.dateEcheance ?? 'N/A')),
                      DataCell(Text('\$${a.montant}')),
                      DataCell(Text('\$${a.restanrDu}')),
                    ],
                  ),
                )
                .toList(),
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

  void _showAddLoanRequestDialog(BuildContext context) {
    final motifController = TextEditingController();
    final montantController = TextEditingController();
    final dateController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Request a Loan'),
        content: SingleChildScrollView(
          child: Column(
            children: [
              TextField(
                controller: motifController,
                decoration: const InputDecoration(
                  labelText: 'Loan Purpose',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: montantController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Amount',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: dateController,
                decoration: const InputDecoration(
                  labelText: 'Loan Date (dd/mm/yyyy)',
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
                await _apiService.addLoanRequest(
                  motifPret: motifController.text,
                  datePret: dateController.text,
                  montantPret: int.parse(montantController.text),
                );

                if (mounted) {
                  Navigator.pop(Get.context!);
                  ScaffoldMessenger.of(Get.context!).showSnackBar(
                    const SnackBar(
                      content: Text('Loan request submitted'),
                      backgroundColor: Colors.green,
                    ),
                  );
                  setState(() {
                    _loans = _apiService.getLoans();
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
            child: const Text('Request'),
          ),
        ],
      ),
    );
  }
}
