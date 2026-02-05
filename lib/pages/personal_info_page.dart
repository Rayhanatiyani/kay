import 'package:flutter/material.dart';
import '../services/api_service.dart';
import '../models/personal_info_model.dart';

class PersonalInfoPage extends StatefulWidget {
  const PersonalInfoPage({super.key});

  @override
  State<PersonalInfoPage> createState() => _PersonalInfoPageState();
}

class _PersonalInfoPageState extends State<PersonalInfoPage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final ApiService _apiService = ApiService();

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 6, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Personal Information'),
        backgroundColor: const Color(0xFF1976D2),
        bottom: TabBar(
          controller: _tabController,
          isScrollable: true,
          tabs: const [
            Tab(text: 'Dependents'),
            Tab(text: 'Benefits'),
            Tab(text: 'Sanctions'),
            Tab(text: 'Formations'),
            Tab(text: 'Diplomas'),
            Tab(text: 'Experiences'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildDependentsTab(),
          _buildBenefitsTab(),
          _buildSanctionsTab(),
          _buildFormationsTab(),
          _buildDiplomasTab(),
          _buildExperiencesTab(),
        ],
      ),
    );
  }

  Widget _buildDependentsTab() {
    return FutureBuilder<List<Dependent>>(
      future: _apiService.getDependents(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }
        if (snapshot.hasError) {
          return Center(child: Text('Error: ${snapshot.error}'));
        }
        final dependents = snapshot.data ?? [];
        if (dependents.isEmpty) {
          return const Center(child: Text('No dependents'));
        }
        return ListView.builder(
          padding: const EdgeInsets.all(12),
          itemCount: dependents.length,
          itemBuilder: (context, index) {
            final dep = dependents[index];
            return Card(
              margin: const EdgeInsets.symmetric(vertical: 8),
              child: ListTile(
                title: Text('${dep.prenom} ${dep.nom}'),
                subtitle: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 4),
                    Text('Type: ${dep.typeCharge}'),
                    Text('Date of Birth: ${dep.dateNaissance}'),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildBenefitsTab() {
    return FutureBuilder<List<Benefit>>(
      future: _apiService.getBenefits(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }
        if (snapshot.hasError) {
          return Center(child: Text('Error: ${snapshot.error}'));
        }
        final benefits = snapshot.data ?? [];
        if (benefits.isEmpty) {
          return const Center(child: Text('No benefits'));
        }
        return ListView.builder(
          padding: const EdgeInsets.all(12),
          itemCount: benefits.length,
          itemBuilder: (context, index) {
            final benefit = benefits[index];
            return Card(
              margin: const EdgeInsets.symmetric(vertical: 8),
              child: ListTile(
                title: Text(benefit.avantage ?? 'N/A'),
                subtitle: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 4),
                    Text('${benefit.description}'),
                    Text('Serial: ${benefit.numSerie}'),
                    Text('Status: ${benefit.statut}'),
                  ],
                ),
                trailing: Chip(
                  label: Text(benefit.statut ?? 'N/A'),
                  backgroundColor: benefit.statut == 'Actif'
                      ? Colors.green
                      : Colors.red,
                ),
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildSanctionsTab() {
    return FutureBuilder<List<Sanction>>(
      future: _apiService.getSanctions(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }
        if (snapshot.hasError) {
          return Center(child: Text('Error: ${snapshot.error}'));
        }
        final sanctions = snapshot.data ?? [];
        if (sanctions.isEmpty) {
          return const Center(child: Text('No sanctions'));
        }
        return ListView.builder(
          padding: const EdgeInsets.all(12),
          itemCount: sanctions.length,
          itemBuilder: (context, index) {
            final sanction = sanctions[index];
            return Card(
              margin: const EdgeInsets.symmetric(vertical: 8),
              child: ListTile(
                title: Text(sanction.sanction ?? 'N/A'),
                subtitle: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 4),
                    Text('${sanction.description}'),
                    Text('Date: ${sanction.dateSanction}'),
                    if (sanction.nbJour != null && sanction.nbJour! > 0)
                      Text('Days: ${sanction.nbJour}'),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildFormationsTab() {
    return FutureBuilder<List<Formation>>(
      future: _apiService.getFormations(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }
        if (snapshot.hasError) {
          return Center(child: Text('Error: ${snapshot.error}'));
        }
        final formations = snapshot.data ?? [];
        if (formations.isEmpty) {
          return const Center(child: Text('No formations'));
        }
        return ListView.builder(
          padding: const EdgeInsets.all(12),
          itemCount: formations.length,
          itemBuilder: (context, index) {
            final formation = formations[index];
            return Card(
              margin: const EdgeInsets.symmetric(vertical: 8),
              child: ListTile(
                title: Text(formation.libelle ?? 'N/A'),
                subtitle: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 4),
                    Text('Theme: ${formation.theme}'),
                    Text('Duration: ${formation.duree} days'),
                    Text('Group: ${formation.groupe}'),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildDiplomasTab() {
    return FutureBuilder<List<Diploma>>(
      future: _apiService.getDiplomas(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }
        if (snapshot.hasError) {
          return Center(child: Text('Error: ${snapshot.error}'));
        }
        final diplomas = snapshot.data ?? [];
        if (diplomas.isEmpty) {
          return const Center(child: Text('No diplomas'));
        }
        return ListView.builder(
          padding: const EdgeInsets.all(12),
          itemCount: diplomas.length,
          itemBuilder: (context, index) {
            final diploma = diplomas[index];
            return Card(
              margin: const EdgeInsets.symmetric(vertical: 8),
              child: ListTile(
                title: Text('${diploma.type} - ${diploma.niveau}'),
                subtitle: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 4),
                    Text('Institution: ${diploma.etablissement}'),
                    Text('${diploma.anneeDebut} - ${diploma.anneeFin}'),
                    Text('Location: ${diploma.ville}, ${diploma.pays}'),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildExperiencesTab() {
    return FutureBuilder<List<Experience>>(
      future: _apiService.getExperiences(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }
        if (snapshot.hasError) {
          return Center(child: Text('Error: ${snapshot.error}'));
        }
        final experiences = snapshot.data ?? [];
        if (experiences.isEmpty) {
          return const Center(child: Text('No experiences'));
        }
        return ListView.builder(
          padding: const EdgeInsets.all(12),
          itemCount: experiences.length,
          itemBuilder: (context, index) {
            final exp = experiences[index];
            return Card(
              margin: const EdgeInsets.symmetric(vertical: 8),
              child: ListTile(
                title: Text(exp.fonction ?? 'N/A'),
                subtitle: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 4),
                    Text('Organization: ${exp.organisme}'),
                    Text('${exp.dateDebut} - ${exp.dateFin}'),
                    Text('Location: ${exp.ville}, ${exp.pays}'),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }
}
