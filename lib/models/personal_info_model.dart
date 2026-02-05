class Dependent {
  final String? dateNaissance;
  final String? dateDeclaration;
  final String? typeCharge;
  final String? sexe;
  final String? nom;
  final String? prenom;

  Dependent({
    this.dateNaissance,
    this.dateDeclaration,
    this.typeCharge,
    this.sexe,
    this.nom,
    this.prenom,
  });

  factory Dependent.fromJson(Map<String, dynamic> json) {
    return Dependent(
      dateNaissance: json['dateNaissance'],
      dateDeclaration: json['dateDeclaration'],
      typeCharge: json['typeCharge'],
      sexe: json['sexe'],
      nom: json['nom'],
      prenom: json['prenom'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'dateNaissance': dateNaissance,
      'dateDeclaration': dateDeclaration,
      'typeCharge': typeCharge,
      'sexe': sexe,
      'nom': nom,
      'prenom': prenom,
    };
  }
}

class Benefit {
  final String? dateDebut;
  final String? avantage;
  final String? description;
  final String? dateFin;
  final String? numSerie;
  final String? statut;
  final String? commentaire;

  Benefit({
    this.dateDebut,
    this.avantage,
    this.description,
    this.dateFin,
    this.numSerie,
    this.statut,
    this.commentaire,
  });

  factory Benefit.fromJson(Map<String, dynamic> json) {
    return Benefit(
      dateDebut: json['dateDebut'],
      avantage: json['avantage'],
      description: json['description'],
      dateFin: json['dateFin'],
      numSerie: json['numSerie'],
      statut: json['statut'],
      commentaire: json['commentaire'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'dateDebut': dateDebut,
      'avantage': avantage,
      'description': description,
      'dateFin': dateFin,
      'numSerie': numSerie,
      'statut': statut,
      'commentaire': commentaire,
    };
  }
}

class Sanction {
  final String? sanction;
  final String? description;
  final String? dateSanction;
  final int? id;
  final int? nbJour;
  final String? dateDecision;

  Sanction({
    this.sanction,
    this.description,
    this.dateSanction,
    this.id,
    this.nbJour,
    this.dateDecision,
  });

  factory Sanction.fromJson(Map<String, dynamic> json) {
    return Sanction(
      sanction: json['sanction'],
      description: json['description'],
      dateSanction: json['dateSanction'],
      id: json['id'],
      nbJour: json['nbJour'],
      dateDecision: json['dateDecision'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'sanction': sanction,
      'description': description,
      'dateSanction': dateSanction,
      'id': id,
      'nbJour': nbJour,
      'dateDecision': dateDecision,
    };
  }
}

class Formation {
  final String? dateDebut;
  final String? libelle;
  final int? duree;
  final String? theme;
  final int? id;
  final String? groupe;
  final String? dateFin;

  Formation({
    this.dateDebut,
    this.libelle,
    this.duree,
    this.theme,
    this.id,
    this.groupe,
    this.dateFin,
  });

  factory Formation.fromJson(Map<String, dynamic> json) {
    return Formation(
      dateDebut: json['dateDebut'],
      libelle: json['libelle'],
      duree: json['duree'],
      theme: json['theme'],
      id: json['id'],
      groupe: json['groupe'],
      dateFin: json['dateFin'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'dateDebut': dateDebut,
      'libelle': libelle,
      'duree': duree,
      'theme': theme,
      'id': id,
      'groupe': groupe,
      'dateFin': dateFin,
    };
  }
}

class Diploma {
  final String? ville;
  final int? anneeDebut;
  final int? anneeFin;
  final String? description;
  final String? etablissement;
  final int? id;
  final String? type;
  final String? niveau;
  final String? pays;

  Diploma({
    this.ville,
    this.anneeDebut,
    this.anneeFin,
    this.description,
    this.etablissement,
    this.id,
    this.type,
    this.niveau,
    this.pays,
  });

  factory Diploma.fromJson(Map<String, dynamic> json) {
    return Diploma(
      ville: json['ville'],
      anneeDebut: json['anneeDebut'],
      anneeFin: json['anneeFin'],
      description: json['description'],
      etablissement: json['etablissement'],
      id: json['id'],
      type: json['type'],
      niveau: json['niveau'],
      pays: json['pays'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'ville': ville,
      'anneeDebut': anneeDebut,
      'anneeFin': anneeFin,
      'description': description,
      'etablissement': etablissement,
      'id': id,
      'type': type,
      'niveau': niveau,
      'pays': pays,
    };
  }
}

class Experience {
  final String? ville;
  final String? dateDebut;
  final String? fonction;
  final String? description;
  final String? organisme;
  final int? id;
  final String? dateFin;
  final String? intituleExperience;
  final String? pays;

  Experience({
    this.ville,
    this.dateDebut,
    this.fonction,
    this.description,
    this.organisme,
    this.id,
    this.dateFin,
    this.intituleExperience,
    this.pays,
  });

  factory Experience.fromJson(Map<String, dynamic> json) {
    return Experience(
      ville: json['ville'],
      dateDebut: json['dateDebut'],
      fonction: json['fonction'],
      description: json['description'],
      organisme: json['organisme'],
      id: json['id'],
      dateFin: json['dateFin'],
      intituleExperience: json['intituleExperience'],
      pays: json['pays'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'ville': ville,
      'dateDebut': dateDebut,
      'fonction': fonction,
      'description': description,
      'organisme': organisme,
      'id': id,
      'dateFin': dateFin,
      'intituleExperience': intituleExperience,
      'pays': pays,
    };
  }
}
