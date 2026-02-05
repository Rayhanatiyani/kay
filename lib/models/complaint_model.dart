class Complaint {
  final String? dateReclamation;
  final String? libelle;
  final String? dateTraitement;
  final int? id;
  final String? reclamation;
  final String? type;
  final String? statut;

  Complaint({
    this.dateReclamation,
    this.libelle,
    this.dateTraitement,
    this.id,
    this.reclamation,
    this.type,
    this.statut,
  });

  factory Complaint.fromJson(Map<String, dynamic> json) {
    return Complaint(
      dateReclamation: json['dateReclamation'],
      libelle: json['libelle'],
      dateTraitement: json['dateTraitement'],
      id: json['id'],
      reclamation: json['reclamation'],
      type: json['type'],
      statut: json['statut'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'dateReclamation': dateReclamation,
      'libelle': libelle,
      'dateTraitement': dateTraitement,
      'id': id,
      'reclamation': reclamation,
      'type': type,
      'statut': statut,
    };
  }
}
