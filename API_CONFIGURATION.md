# API Configuration & Credentials Guide

## Backend API Details

### Base Configuration
```
Base URL: http://cloud.kaytechnology.com:1022/HRPERFECT/
API Path: rhapi.do
Protocol: HTTP (Can be changed to HTTPS in production)
```

### Authentication

#### Login Endpoint
```
POST /rhapi.do?do=authentificationMobile

Request Body:
{
    "login": "your_username",
    "pwd": "your_password"
}

Response (Success - 200):
{
    "departement": "Department Name",
    "categorie": "Employee Category",
    "matricule": "Employee ID",
    "numCnss": "CNSS Number",
    "dateNaissance": "Date of Birth",
    "telephoneMobile": "Mobile Phone",
    "situationFamilliale": "Marital Status",
    "photo": "Photo URL",
    "sexe": "Gender",
    "anciente": "Seniority",
    "type": "Contract Type",
    "nom": "Last Name",
    "dateRecrutement": "Recruitment Date",
    "fonction": "Job Title",
    "adresse": "Address",
    "telephoneFixe": "Fixed Phone",
    "numCin": "CIN Number",
    "poste": "Position",
    "prenom": "First Name",
    "age": "Age",
    "email": "Email",
    "roles": [
        {"role": "PROFIL_N1"},
        {"role": "PROFIL_N2"}
    ]
}

Response (Error - 400):
{
    "MSG": "Identifiant ou mot de passe invalide !!"
}
```

## API Endpoints Reference

### 1. Leave/Congé Management

#### Get My Leaves
```
GET /rhapi.do?do=mesConges

Response:
[
    {
        "dateDebut": "15/08/2022",
        "libelle": "conge annuel",
        "nbJourOuvrable": 11,
        "dateFin": "26/08/2022",
        "annee": "2022",
        "typeConge": "Congé annuel",
        "statut": "Validé"
    }
]

Possible Status: [Demande, Validé, Rejeté, Annulé]
```

#### Add Leave Request
```
POST /rhapi.do?do=addConges

Request Body:
{
    "libelle": "Optional description",
    "dateDebut": "05/10/2023",
    "dateFin": "07/10/2023",
    "ttjourneDebut": "tout",
    "ttjourneFin": "tout"
}

Response (Success - 200):
[{"MSG": "Demande de congé ajouté."}]

Response (Error - 400):
[{"MSG": "Demande de congé à cheval avec un autre congé !!"}]
```

### 2. Mission Management

#### Get All Missions
```
GET /rhapi.do?do=missions

Response:
[
    {
        "accopagnateur": "Name",
        "matricule": "ID",
        "dateAnnulation": "-",
        "numMission": "22493",
        "dateDepart": "01/11/2021 08:00",
        "nbJour": 0,
        "carburant": "Diesel",
        "objet": "Mission Purpose",
        "marque": "",
        "entite": "Department",
        "etrange": "Non",
        "dateRetour": "01/11/2021 17:00",
        "nbCheveaux": "6 CV",
        "fonction": "Job Title",
        "designation": "Location",
        "moyenTransport": "Voiture de Service",
        "statut": "Actif"
    }
]
```

#### Add Mission
```
POST /rhapi.do?do=addMissions

Request Body:
{
    "accompagnateur": "Name",
    "carburant": "Diesel",
    "dateDepart": "01/10/2023",
    "heureDepart": "08",
    "minDepart": "30",
    "dateRetour": "01/10/2023",
    "heureRetour": "17",
    "minRetour": "30",
    "destination": "Destination",
    "etrange": "Non",
    "marque": "",
    "nbCheveaux": "6 CV",
    "moyenTransport": "Voiture de Service",
    "nbJour": 1,
    "objet": "Mission Objective",
    "matricule": "Employee ID"
}

Response: [{"MSG": "Votre mission est ajoutée."}]
```

### 3. Loan Management

#### Get Loan Requests
```
GET /rhapi.do?do=listDemandesPrets

Response:
[
    {
        "dateCreation": "15/01/2023",
        "dateRejet": "",
        "datePret": "17/01/2023",
        "encryptedId": "NwoOYHTOZgI=",
        "montant": "4",
        "dateValidation": "15/01/2023",
        "statut": "Validé"
    }
]
```

#### Get Active Loans
```
GET /rhapi.do?do=listPrets

Response:
[
    {
        "montantEcheance": 1000,
        "dateDebut": "01/10/2023",
        "encryptedId": "NTbEjuY6ef8=",
        "description": "Loan Type",
        "montant": 10000,
        "montantLastEcheance": 0,
        "dateFin": "31/07/2024",
        "type": "PRET SOCIETE",
        "dateCloture": "",
        "nbEcheance": 10,
        "statut": "Actif"
    }
]
```

#### Get Loan Amortization Schedule
```
GET /rhapi.do?do=detailPret&encryptedId=NTbEjuY6ef8=

Response:
[
    {
        "numEcheance": 1,
        "dateEcheance": "01/10/2023",
        "montant": 1000,
        "restanrDu": 9000,
        "etat": "En cours",
        "statut": "Actif"
    }
]
```

#### Add Loan Request
```
POST /rhapi.do?do=addDemandesPrets

Request Body:
{
    "motifPret": "Loan Purpose",
    "datePret": "30/10/2023",
    "montantPret": 15000
}

Response: [{"MSG": "Votre demande est ajouté."}]
```

### 4. Personal Information

#### Get Dependents
```
GET /rhapi.do?do=mesPaersonnesAcharges

Response:
[
    {
        "dateNaissance": "02/11/1992",
        "dateDeclaration": "02/10/2021",
        "typeCharge": "Epouse",
        "sexe": "F",
        "nom": "LastName",
        "prenom": "FirstName"
    }
]

Possible Types: [Epouse, Fils, Fille, etc.]
```

#### Get Benefits/Avantages
```
GET /rhapi.do?do=mesAvantagesNatures

Response:
[
    {
        "dateDebut": "10/10/2023",
        "avantage": "Voiture",
        "description": "Car Details",
        "dateFin": "",
        "numSerie": "Serial",
        "statut": "Actif"
    }
]

Possible Status: [Actif, Retourné]
```

#### Get Sanctions
```
GET /rhapi.do?do=mesSanctions

Response:
[
    {
        "sanction": "Mise en garde",
        "description": "Reason",
        "dateSanction": "04/05/2021",
        "id": 366,
        "nbJour": 0,
        "dateDecision": "04/05/2021"
    }
]
```

#### Get Formations
```
GET /rhapi.do?do=mesFormations

Response:
[
    {
        "dateDebut": "26/12/2022",
        "libelle": "Training Name",
        "duree": 2,
        "theme": "Theme",
        "id": 46,
        "groupe": "Group",
        "dateFin": "26/12/2022"
    }
]
```

#### Get Diplomas
```
GET /rhapi.do?do=mesDiplomes

Response:
[
    {
        "ville": "City",
        "anneeDebut": 2013,
        "anneeFin": 2019,
        "description": "Details",
        "etablissement": "Institution",
        "id": 1,
        "type": "LICENCE",
        "niveau": "BAC+4",
        "pays": "MAROC"
    }
]
```

#### Get Experiences
```
GET /rhapi.do?do=mesExperiences

Response:
[
    {
        "ville": "City",
        "dateDebut": "20/07/2020",
        "fonction": "Job Title",
        "description": "Details",
        "organisme": "Organization",
        "id": 2,
        "dateFin": "31/12/2020",
        "intituleExperience": "Experience Title",
        "pays": "Maroc"
    }
]
```

### 5. Payroll

#### Get Payslips
```
GET /rhapi.do?do=mesPaies

Response:
[
    {
        "dateDebut": "01/10/2022",
        "netPaye": 3350.24,
        "encryptedId": "dMkcn+lx3oM=",
        "banque": "Bank Name",
        "numCompte": "Account Number",
        "dateFin": "31/10/2022",
        "modePaie": "VIREMENT_CAM"
    }
]

Possible Payment Methods: [CHEQUE, VIREMENT_CAM, VIREMENT_BANK, etc.]
```

### 6. Exit Requests

#### Get Exit Requests
```
GET /rhapi.do?do=demandesSorties

Response:
[
    {
        "dateRejet": "",
        "libelle": "Exit Description",
        "dateSortie": "17/01/2023",
        "heureSortieFin": "10:00",
        "dateValidation": "15/01/2023",
        "statut": "Validé",
        "heureSortieDebut": "08:00"
    }
]

Possible Status: [Validé, Rejeté, Demande]
```

#### Add Exit Request
```
POST /rhapi.do?do=demandesSorties

Request Body:
{
    "libelle": "Purpose",
    "dateSortie": "01/10/2023",
    "heureDebut": "10:30",
    "heureFin": "17:00"
}

Response: [{"MSG": "Votre demande est ajouté."}]
```

### 7. Complaints

#### Get Complaints
```
GET /rhapi.do?do=reclamations

Response:
[
    {
        "dateReclamation": "20/10/2023",
        "libelle": "Complaint Subject",
        "dateTraitement": "En cours...",
        "id": 22,
        "reclamation": "Complaint Details",
        "type": "ALERTE",
        "statut": "En cours"
    }
]

Possible Status: [En cours, Traitée]
```

#### Add Complaint
```
POST /rhapi.do?do=addReclamations

Request Body:
{
    "reclamation": "Complaint Details..."
}

Response: [{"MSG": "Votre réclamation est ajoutée."}]
```

### 8. Planning

#### Get Planning Types
```
GET /rhapi.do?do=getTypesPlannings

Response:
[
    {
        "libelle": "Controle agence",
        "id": 1
    },
    {
        "libelle": "Controle antenne",
        "id": 2
    },
    {
        "libelle": "Recouvrement",
        "id": 3
    }
]
```

#### Get Planning List
```
POST /rhapi.do?do=listPlannings

Request Body:
{
    "date_debut": "",
    "date_fin": ""
}

Response:
[
    {
        "dateCreation": "",
        "datePrevu": "05/11/2023 16:30",
        "employe": "Employee Name",
        "pv": "PV Type",
        "typePlanning": "Planning Type",
        "id": 2,
        "dateRealise": "05/12/2023 14:11",
        "objet": "Planning Object",
        "statut": "25"
    }
]

Status Codes:
- 8: Planifié (Scheduled)
- 21: Annulé (Cancelled)
- 25: Exécuté (Executed)
- 26: Reporté (Postponed)
```

#### Add Planning
```
POST /rhapi.do?do=addPlannings

Request Body:
{
    "idTypeVisite": "1",
    "client": "Client Name",
    "objet": "Planning Object",
    "datePrevu": "05/11/2023 16:30"
}
```

#### Execute Planning
```
POST /rhapi.do?do=executerPlannings

Request Body:
{
    "idPlanning": "2",
    "pv": "PV de visite"
}
```

#### Cancel Planning
```
POST /rhapi.do?do=annulerPlannings

Request Body:
{
    "idPlanning": "1",
    "pv": "PV d'annulation visite"
}
```

## Date Formats

All dates use the format: **DD/MM/YYYY**

Examples:
- `15/08/2022` (August 15, 2022)
- `01/10/2023` (October 1, 2023)
- `25/12/2023` (December 25, 2023)

Time format: **HH:MM** (24-hour)

## Error Handling

All error responses include:
```json
{
    "MSG": "Error message description"
}
```

Common HTTP Status Codes:
- `200` - Success
- `400` - Bad Request
- `401` - Unauthorized
- `403` - Forbidden
- `404` - Not Found
- `500` - Server Error

## Data Type Conventions

- **Dates**: String format "DD/MM/YYYY"
- **Times**: String format "HH:MM"
- **Currency**: Numbers (can be int or double)
- **IDs**: Integer or String (encrypted)
- **Booleans**: String ("true"/"false") or numeric (0/1)
- **Status**: String enum

## Important Notes

1. **EncryptedId**: Some endpoints require encrypted IDs returned from previous requests
2. **Session Management**: Session is maintained via the credentials stored locally
3. **Date Handling**: Always format dates as DD/MM/YYYY when sending to API
4. **File Paths**: Photo URLs are fully qualified URLs (http://...)
5. **Null Values**: Fields may be empty string ("") rather than null

---

**Last Updated**: January 22, 2026
**API Version**: 1.0
