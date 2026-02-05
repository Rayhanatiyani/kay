class Mission {
  final String? accopagnateur;
  final String? matricule;
  final String? dateAnnulation;
  final String? numMission;
  final String? dateDepart;
  final int? nbJour;
  final String? carburant;
  final String? objet;
  final String? marque;
  final String? entite;
  final String? etrange;
  final String? dateRetour;
  final String? nbCheveaux;
  final String? fonction;
  final String? designation;
  final String? moyenTransport;
  final String? statut;
  final String? encryptedId;
  final String? employe;
  final String? departement;

  Mission({
    this.accopagnateur,
    this.matricule,
    this.dateAnnulation,
    this.numMission,
    this.dateDepart,
    this.nbJour,
    this.carburant,
    this.objet,
    this.marque,
    this.entite,
    this.etrange,
    this.dateRetour,
    this.nbCheveaux,
    this.fonction,
    this.designation,
    this.moyenTransport,
    this.statut,
    this.encryptedId,
    this.employe,
    this.departement,
  });

  factory Mission.fromJson(Map<String, dynamic> json) {
    return Mission(
      accopagnateur: json['accopagnateur'],
      matricule: json['matricule'],
      dateAnnulation: json['dateAnnulation'],
      numMission: json['numMission'],
      dateDepart: json['dateDepart'],
      nbJour: json['nbJour'],
      carburant: json['carburant'],
      objet: json['objet'],
      marque: json['marque'],
      entite: json['entite'],
      etrange: json['etrange'],
      dateRetour: json['dateRetour'],
      nbCheveaux: json['nbCheveaux'],
      fonction: json['fonction'],
      designation: json['designation'],
      moyenTransport: json['moyenTransport'],
      statut: json['statut'],
      encryptedId: json['encryptedId'],
      employe: json['employe'],
      departement: json['departement'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'accopagnateur': accopagnateur,
      'matricule': matricule,
      'dateAnnulation': dateAnnulation,
      'numMission': numMission,
      'dateDepart': dateDepart,
      'nbJour': nbJour,
      'carburant': carburant,
      'objet': objet,
      'marque': marque,
      'entite': entite,
      'etrange': etrange,
      'dateRetour': dateRetour,
      'nbCheveaux': nbCheveaux,
      'fonction': fonction,
      'designation': designation,
      'moyenTransport': moyenTransport,
      'statut': statut,
      'encryptedId': encryptedId,
      'employe': employe,
      'departement': departement,
    };
  }
}
