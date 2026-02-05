// leave_model.dart
class Leave {
  final String dateDebut;
  final String dateFin;
  final String libelle;
  final int nbJourOuvrable;
  final String annee;
  final String typeConge;
  final String statut;
  final String? id;

  Leave({
    required this.dateDebut,
    required this.dateFin,
    required this.libelle,
    required this.nbJourOuvrable,
    required this.annee,
    required this.typeConge,
    required this.statut,
    this.id,
  });

  factory Leave.fromJson(Map<String, dynamic> json) {
    // Debug: print pour voir la structure des données
    print('Leave JSON reçu: $json');
    
    return Leave(
      dateDebut: json['dateDebut']?.toString() ?? '',
      dateFin: json['dateFin']?.toString() ?? '',
      libelle: json['libelle']?.toString() ?? '',
      nbJourOuvrable: _parseInt(json['nbJourOuvrable']),
      annee: json['annee']?.toString() ?? '',
      typeConge: json['typeConge']?.toString() ?? 'Congé annuel',
      statut: json['statut']?.toString() ?? 'Demande',
      id: json['id']?.toString(),
    );
  }

  static int _parseInt(dynamic value) {
    if (value == null) return 0;
    if (value is int) return value;
    if (value is String) {
      return int.tryParse(value) ?? 0;
    }
    if (value is double) return value.toInt();
    return 0;
  }

  Map<String, dynamic> toJson() {
    return {
      'dateDebut': dateDebut,
      'dateFin': dateFin,
      'libelle': libelle,
      'nbJourOuvrable': nbJourOuvrable,
      'annee': annee,
      'typeConge': typeConge,
      'statut': statut,
      if (id != null) 'id': id,
    };
  }
}

class LeaveResponse {
  final String message;

  LeaveResponse({required this.message});

  factory LeaveResponse.fromJson(Map<String, dynamic> json) {
    return LeaveResponse(
      message: json['MSG'] ?? '',
    );
  }
}