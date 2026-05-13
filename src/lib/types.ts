// Types partagés pour toute l'application EDH

export type Role = "admin" | "technicien" | "chef-technicien" | "agent" | "client";

export type User = {
  id: string;
  email: string;
  nom: string;
  prenom: string;
  role: Role;
  telephone: string;
  statut: "actif" | "inactif";
  dateCreation: string;
  photoUrl?: string;
};

export type Panne = {
  id: string;
  clientId: string;
  clientNom: string;
  description: string;
  adresse: string;
  zone: string;
  status: "en-attente" | "assigne" | "en-cours" | "termine";
  priorite: "basse" | "normale" | "urgente";
  dateCreation: string;
  dateAssignation?: string;
  technicienAssigneId?: string;
  technicienNom?: string;
  photos?: string[];
  notes?: string;
};

export type Intervention = {
  id: string;
  panneId: string;
  technicienId: string;
  technicienNom: string;
  dateDebut: string;
  dateFin?: string;
  duree?: number;
  status: "planifiee" | "en-cours" | "terminee" | "annulee";
  descriptionTravaux: string;
  materielUtilise: string[];
  coutMateriel?: number;
  notes?: string;
  photosAvant?: string[];
  photosApres?: string[];
};

export type Client = {
  id: string;
  numeroCompte: string;
  nom: string;
  prenom: string;
  email: string;
  telephone: string;
  adresse: string;
  zone: string;
  typeClient: "residentiel" | "commercial";
  statutCompte: "actif" | "suspendu" | "inactif";
  dateInscription: string;
  soldeCompte: number;
};

export type Facture = {
  id: string;
  numeroFacture: string;
  clientId: string;
  clientNom: string;
  periode: string;
  dateEmission: string;
  dateEcheance: string;
  consommationKwh: number;
  tarifKwh: number;
  montantHt: number;
  taxes: number;
  montantTtc: number;
  statut: "brouillon" | "envoyee" | "payee" | "en-retard";
  datePaiement?: string;
  modePaiement?: "especes" | "carte" | "virement" | "moncash";
  notes?: string;
};

export type Notification = {
  id: string;
  userId: string;
  type: "panne" | "intervention" | "facture" | "paiement" | "commentaire";
  titre: string;
  message: string;
  lue: boolean;
  dateCreation: string;
  lien?: string;
  icone?: string;
  couleur?: string;
};
