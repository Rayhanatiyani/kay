import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/leaves_controller.dart';
import '../controllers/payroll_controller.dart';
import '../controllers/exit_requests_controller.dart';

class HistoryPage extends StatelessWidget {
  HistoryPage({super.key});

  final RxInt selectedTab = 0.obs;
  final RxString searchQuery = ''.obs;

  @override
  Widget build(BuildContext context) {
    final List<String> tabs = [
      'Leaves',
      'Attestations',
      'Exit Requests',
    ];

    return SizedBox.expand(
      child: Column(
      children: [
        // Search Bar
        Padding(
          padding: const EdgeInsets.all(16),
          child: TextField(
            onChanged: (value) {
              searchQuery.value = value.toLowerCase();
            },
            decoration: InputDecoration(
              hintText: 'Search...',
              prefixIcon: const Icon(Icons.search, color: Color(0xFF2D6A4F)),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: const BorderSide(color: Color(0xFF2D6A4F)),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(color: Colors.grey[300]!),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: const BorderSide(color: Color(0xFF2D6A4F), width: 2),
              ),
            ),
          ),
        ),

        // Tab Bar
        SizedBox(
          height: 50,
          child: Obx(
            () => ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 8),
              itemCount: tabs.length,
              itemBuilder: (context, index) {
                final isSelected = selectedTab.value == index;
                return GestureDetector(
                  onTap: () {
                    selectedTab.value = index;
                  },
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    decoration: BoxDecoration(
                      color: isSelected
                          ? const Color(0xFF2D6A4F)
                          : Colors.grey[200],
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Center(
                      child: Text(
                        tabs[index],
                        style: TextStyle(
                          color: isSelected ? Colors.white : Colors.black87,
                          fontWeight: FontWeight.w600,
                          fontSize: 12,
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ),

        // Content
        Expanded(
          child: Obx(
            () => AnimatedSwitcher(
              duration: const Duration(milliseconds: 300),
              transitionBuilder: (child, animation) {
                return FadeTransition(opacity: animation, child: child);
              },
              child: _buildTabContent(
                selectedTab.value,
                searchQuery.value,
                key: ValueKey(selectedTab.value),
              ),
            ),
          ),
        ),
      ],
      ),
    );
  }

  Widget _buildTabContent(int tabIndex, String searchQuery, {required ValueKey key}) {
    switch (tabIndex) {
      case 0:
        return _buildLeavesList(searchQuery, key: key);
      case 1:
        return _buildPayrollList(searchQuery, key: key); // Attestations
      case 2:
        return _buildExitRequestsList(searchQuery, key: key);
      default:
        return Container();
    }
  }

  Widget _buildLeavesList(String searchQuery, {required ValueKey key}) {
    final controller = Get.find<LeavesController>();
    return Obx(
      () {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

       final filtered = controller.leaves
    .where((leave) =>
        leave.libelle.toLowerCase().contains(searchQuery))
    .toList();

        return filtered.isEmpty
            ? Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.beach_access, size: 64, color: Colors.grey[300]),
                    const SizedBox(height: 16),
                    Text(
                      'No leaves found',
                      style: TextStyle(color: Colors.grey[600], fontSize: 16),
                    ),
                  ],
                ),
              )
            : ListView.builder(
  padding: const EdgeInsets.all(16),
  itemCount: filtered.length,
  itemBuilder: (context, index) {
    final leave = filtered[index];
    return _buildListCard(
      icon: Icons.beach_access,
      title: leave.libelle,  // Supprimer le ??
      subtitle: '${leave.dateDebut} to ${leave.dateFin}',
      status: leave.statut,  // Supprimer le ??
    );
  },
            );
      },
    );
  }



  // _buildLoansList removed (not used in simplified History tabs)

  Widget _buildPayrollList(String searchQuery, {required ValueKey key}) {
    final controller = Get.find<PayrollController>();
    return Obx(
      () {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        final filtered = controller.payslips
            .where((payslip) =>
                payslip.dateDebut?.toLowerCase().contains(searchQuery) ?? false)
            .toList();

        return filtered.isEmpty
            ? Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.receipt_long, size: 64, color: Colors.grey[300]),
                    const SizedBox(height: 16),
                    Text(
                      'No payslips found',
                      style: TextStyle(color: Colors.grey[600], fontSize: 16),
                    ),
                  ],
                ),
              )
            : ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: filtered.length,
                itemBuilder: (context, index) {
                  final payslip = filtered[index];
                  return _buildListCard(
                    icon: Icons.receipt_long,
                    title: payslip.dateDebut ?? 'Payslip',
                    subtitle: 'Net: ${payslip.netPaye} \$',
                    status: 'Paid',
                  );
                },
              );
      },
    );
  }

  Widget _buildExitRequestsList(String searchQuery, {required ValueKey key}) {
    final controller = Get.find<ExitRequestsController>();
    return Obx(
      () {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        final filtered = controller.exitRequests
            .where((exit) =>
                exit.libelle?.toLowerCase().contains(searchQuery) ?? false)
            .toList();

        return filtered.isEmpty
            ? Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.logout, size: 64, color: Colors.grey[300]),
                    const SizedBox(height: 16),
                    Text(
                      'No exit requests found',
                      style: TextStyle(color: Colors.grey[600], fontSize: 16),
                    ),
                  ],
                ),
              )
            : ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: filtered.length,
                itemBuilder: (context, index) {
                  final exit = filtered[index];
                  return _buildListCard(
                    icon: Icons.logout,
                    title: exit.libelle ?? 'Exit Request',
                    subtitle: exit.dateSortie ?? 'N/A',
                    status: exit.statut ?? 'Pending',
                  );
                },
              );
      },
    );
  }

  


  Widget _buildListCard({
    required IconData icon,
    required String title,
    required String subtitle,
    required String status,
  }) {
    Color statusColor = status.toLowerCase() == 'pending'
        ? Colors.orange
        : status.toLowerCase() == 'approved' ||
                status.toLowerCase() == 'paid'
            ? Colors.green
            : Colors.grey;

    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withValues(alpha: 0.1),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: ListTile(
          leading: Container(
            decoration: BoxDecoration(
              color: const Color(0xFF2D6A4F).withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            padding: const EdgeInsets.all(10),
            child: Icon(icon, color: const Color(0xFF2D6A4F)),
          ),
          title: Text(
            title,
            style: const TextStyle(fontWeight: FontWeight.w600),
          ),
          subtitle: Text(subtitle, maxLines: 1, overflow: TextOverflow.ellipsis),
          trailing: Chip(
            label: Text(
              status,
              style: const TextStyle(fontSize: 11, color: Colors.white),
            ),
            backgroundColor: statusColor,
            padding: EdgeInsets.zero,
          ),
        ),
      ),
    );
  }
}
