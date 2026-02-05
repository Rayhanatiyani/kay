class ExitRequest {
  final String? dateRejet;
  final String? libelle;
  final String? dateSortie;
  final String? heureSortieFin;
  final String? dateValidation;
  final String? statut;
  final String? heureSortieDebut;
  final int? id;
  final String? employe;

  ExitRequest({
    this.dateRejet,
    this.libelle,
    this.dateSortie,
    this.heureSortieFin,
    this.dateValidation,
    this.statut,
    this.heureSortieDebut,
    this.id,
    this.employe,
  });

  factory ExitRequest.fromJson(Map<String, dynamic> json) {
    return ExitRequest(
      dateRejet: json['dateRejet'],
      libelle: json['libelle'],
      dateSortie: json['dateSortie'],
      heureSortieFin: json['heureSortieFin'],
      dateValidation: json['dateValidation'],
      statut: json['statut'],
      heureSortieDebut: json['heureSortieDebut'],
      id: json['id'],
      employe: json['employe'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'dateRejet': dateRejet,
      'libelle': libelle,
      'dateSortie': dateSortie,
      'heureSortieFin': heureSortieFin,
      'dateValidation': dateValidation,
      'statut': statut,
      'heureSortieDebut': heureSortieDebut,
      'id': id,
      'employe': employe,
    };
  }
}
