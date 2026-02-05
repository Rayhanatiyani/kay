class Loan {
  final String? dateCreation;
  final String? dateRejet;
  final String? datePret;
  final String? encryptedId;
  final String? montant;
  final String? dateValidation;
  final String? statut;

  Loan({
    this.dateCreation,
    this.dateRejet,
    this.datePret,
    this.encryptedId,
    this.montant,
    this.dateValidation,
    this.statut,
  });

  factory Loan.fromJson(Map<String, dynamic> json) {
    return Loan(
      dateCreation: json['dateCreation'],
      dateRejet: json['dateRejet'],
      datePret: json['datePret'],
      encryptedId: json['encryptedId'],
      montant: json['montant'].toString(),
      dateValidation: json['dateValidation'],
      statut: json['statut'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'dateCreation': dateCreation,
      'dateRejet': dateRejet,
      'datePret': datePret,
      'encryptedId': encryptedId,
      'montant': montant,
      'dateValidation': dateValidation,
      'statut': statut,
    };
  }
}

class LoanDetail {
  final int? montantEcheance;
  final String? dateDebut;
  final String? encryptedId;
  final String? description;
  final int? montant;
  final int? montantLastEcheance;
  final String? dateFin;
  final String? type;
  final String? dateCloture;
  final int? nbEcheance;
  final String? statut;

  LoanDetail({
    this.montantEcheance,
    this.dateDebut,
    this.encryptedId,
    this.description,
    this.montant,
    this.montantLastEcheance,
    this.dateFin,
    this.type,
    this.dateCloture,
    this.nbEcheance,
    this.statut,
  });

  factory LoanDetail.fromJson(Map<String, dynamic> json) {
    return LoanDetail(
      montantEcheance: json['montantEcheance'],
      dateDebut: json['dateDebut'],
      encryptedId: json['encryptedId'],
      description: json['description'],
      montant: json['montant'],
      montantLastEcheance: json['montantLastEcheance'],
      dateFin: json['dateFin'],
      type: json['type'],
      dateCloture: json['dateCloture'],
      nbEcheance: json['nbEcheance'],
      statut: json['statut'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'montantEcheance': montantEcheance,
      'dateDebut': dateDebut,
      'encryptedId': encryptedId,
      'description': description,
      'montant': montant,
      'montantLastEcheance': montantLastEcheance,
      'dateFin': dateFin,
      'type': type,
      'dateCloture': dateCloture,
      'nbEcheance': nbEcheance,
      'statut': statut,
    };
  }
}

class LoanAmortization {
  final int? numEcheance;
  final String? dateEcheance;
  final int? montant;
  final int? restanrDu;
  final String? etat;
  final String? statut;

  LoanAmortization({
    this.numEcheance,
    this.dateEcheance,
    this.montant,
    this.restanrDu,
    this.etat,
    this.statut,
  });

  factory LoanAmortization.fromJson(Map<String, dynamic> json) {
    return LoanAmortization(
      numEcheance: json['numEcheance'],
      dateEcheance: json['dateEcheance'],
      montant: json['montant'],
      restanrDu: json['restanrDu'],
      etat: json['etat'],
      statut: json['statut'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'numEcheance': numEcheance,
      'dateEcheance': dateEcheance,
      'montant': montant,
      'restanrDu': restanrDu,
      'etat': etat,
      'statut': statut,
    };
  }
}
