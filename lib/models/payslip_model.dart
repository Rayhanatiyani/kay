class Payslip {
  final String? dateDebut;
  final double? netPaye;
  final String? encryptedId;
  final String? banque;
  final String? numCompte;
  final String? dateFin;
  final String? modePaie;

  Payslip({
    this.dateDebut,
    this.netPaye,
    this.encryptedId,
    this.banque,
    this.numCompte,
    this.dateFin,
    this.modePaie,
  });

  factory Payslip.fromJson(Map<String, dynamic> json) {
    return Payslip(
      dateDebut: json['dateDebut'],
      netPaye: json['netPaye'] is int ? (json['netPaye'] as int).toDouble() : json['netPaye'],
      encryptedId: json['encryptedId'],
      banque: json['banque'],
      numCompte: json['numCompte'],
      dateFin: json['dateFin'],
      modePaie: json['modePaie'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'dateDebut': dateDebut,
      'netPaye': netPaye,
      'encryptedId': encryptedId,
      'banque': banque,
      'numCompte': numCompte,
      'dateFin': dateFin,
      'modePaie': modePaie,
    };
  }
}
