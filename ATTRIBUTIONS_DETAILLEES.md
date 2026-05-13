# 📋 ATTRIBUTIONS DÉTAILLÉES - PROJET EDH

## 🎯 Vue d'ensemble

Ce document détaille **exactement ce que chaque développeur doit coder** dans le projet Plateforme Zéro Papier EDH.

---

## 👨‍💻 DÉVELOPPEUR 1 (VOUS) : CSS & DESIGN

### ✅ Fichiers déjà créés
- `/src/styles/theme.css` - Variables CSS EDH
- `/src/styles/custom.css` - Classes utilitaires EDH

### 🔨 Fichiers à modifier/créer

#### 1. `/src/styles/fonts.css`
**Importer les polices Google Fonts :**
```css
@import url('https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap');

body {
  font-family: 'Inter', sans-serif;
}

h1, h2, h3, h4, h5, h6 {
  font-family: 'Inter', sans-serif;
}
```

#### 2. `/src/styles/index.css`
**Vérifier que tous les fichiers CSS sont importés :**
```css
@import "./tailwind.css";
@import "./theme.css";
@import "./custom.css";
@import "./fonts.css";
```

#### 3. Responsive Design
**Ajouter dans `/src/styles/custom.css` :**

**Mobile (< 768px) :**
- Cacher la sidebar desktop
- Afficher menu hamburger
- Réduire padding des cartes
- Stacker les graphiques verticalement

**Tablette (768px - 1024px) :**
- Sidebar réduite (icônes seulement)
- Graphiques en 2 colonnes

**Desktop (> 1024px) :**
- Sidebar complète
- Graphiques en grille

**Code à ajouter :**
```css
/* Cartes responsive */
@media (max-width: 768px) {
  .stats-grid {
    grid-template-columns: 1fr;
  }
  
  .chart-container {
    width: 100%;
    height: 300px;
  }
  
  .table-container {
    overflow-x: auto;
  }
}

@media (min-width: 769px) and (max-width: 1024px) {
  .stats-grid {
    grid-template-columns: repeat(2, 1fr);
  }
}

@media (min-width: 1025px) {
  .stats-grid {
    grid-template-columns: repeat(4, 1fr);
  }
}
```

### ✅ Checklist complète
- [ ] Polices importées et appliquées
- [ ] Tous les CSS importés dans index.css
- [ ] Media queries responsive ajoutées
- [ ] Classes custom testées sur tous les composants
- [ ] Animations fonctionnent correctement
- [ ] Logo EDH bien positionné
- [ ] Couleurs cohérentes partout

---

## 👨‍💻 DÉVELOPPEUR 2 : AUTHENTIFICATION & LAYOUT

### 🔨 Fichiers à coder

#### 1. `/src/app/pages/Login.tsx`

**Ce qu'il faut coder :**

```tsx
import { useState } from "react";
import { useNavigate } from "react-router";
import { Button } from "@/components/ui/button";
import { Input } from "@/components/ui/input";
import { Label } from "@/components/ui/label";
import { Select, SelectContent, SelectItem, SelectTrigger, SelectValue } from "@/components/ui/select";
import { Card, CardContent, CardHeader, CardTitle } from "@/components/ui/card";
import type { Role } from "@/lib/types";
import edhLogo from "../../imports/edh.jpg";

export function Login() {
  const [email, setEmail] = useState("");
  const [password, setPassword] = useState("");
  const [role, setRole] = useState<Role>("admin");
  const navigate = useNavigate();

  const handleLogin = (e: React.FormEvent) => {
    e.preventDefault();
    
    // Sauvegarder le rôle dans localStorage
    localStorage.setItem("userRole", role);
    localStorage.setItem("userName", "Utilisateur Demo");
    
    // Rediriger selon le rôle
    if (role === "admin") navigate("/admin");
    if (role === "technicien") navigate("/technicien");
    if (role === "chef-technicien") navigate("/chef-technicien");
    if (role === "agent") navigate("/agent");
    if (role === "client") navigate("/client");
  };

  return (
    <div className="min-h-screen flex items-center justify-center bg-gradient-edh">
      {/* Formulaire de connexion avec :
        - Logo EDH centré
        - Input email
        - Input password
        - Select rôle (5 options)
        - Bouton "Se connecter" orange
      */}
      
      {/* TODO: Coder le JSX complet */}
    </div>
  );
}
```

**Points clés :**
- [ ] Formulaire avec validation
- [ ] Logo EDH en haut (image importée)
- [ ] Select avec 5 rôles
- [ ] Bouton orange EDH
- [ ] Redirection selon rôle
- [ ] Stockage dans localStorage

---

#### 2. `/src/app/components/Sidebar.tsx` (À CRÉER)

**Ce qu'il faut coder :**

```tsx
import { Link, useLocation } from "react-router";
import { 
  Home, Users, AlertCircle, Wrench, Calendar, 
  FileText, Bell, LogOut, Menu, X 
} from "lucide-react";
import type { Role } from "@/lib/types";
import edhLogo from "../../imports/edh.jpg";

interface SidebarProps {
  role: Role;
  isOpen: boolean;
  onClose: () => void;
}

export function Sidebar({ role, isOpen, onClose }: SidebarProps) {
  const location = useLocation();
  
  // Menus par rôle
  const menuItems = {
    admin: [
      { path: "/admin", icon: Home, label: "Dashboard" },
      { path: "/admin/pannes", icon: AlertCircle, label: "Pannes" },
      { path: "/admin/interventions", icon: Wrench, label: "Interventions" },
      { path: "/admin/clients", icon: Users, label: "Clients" },
      { path: "/admin/factures", icon: FileText, label: "Factures" },
      { path: "/admin/utilisateurs", icon: Users, label: "Utilisateurs" },
      { path: "/admin/planning", icon: Calendar, label: "Planning" },
      { path: "/admin/notifications", icon: Bell, label: "Notifications" },
    ],
    // TODO: Ajouter menus pour technicien, chef-technicien, agent, client
  };

  const currentMenu = menuItems[role] || [];
  
  const handleLogout = () => {
    localStorage.clear();
    window.location.href = "/";
  };

  return (
    <aside className="h-screen w-64 bg-[var(--edh-blue-dark)] text-white flex flex-col">
      {/* Logo EDH en haut */}
      {/* Liste des liens */}
      {/* Bouton déconnexion en bas */}
      
      {/* TODO: Coder le JSX complet */}
    </aside>
  );
}
```

**Points clés :**
- [ ] Menus différents par rôle
- [ ] Icônes Lucide React
- [ ] Item actif surligné en orange
- [ ] Logo EDH en haut
- [ ] Bouton déconnexion en bas
- [ ] Responsive (mobile : overlay)

---

#### 3. `/src/app/components/Navbar.tsx` (À CRÉER)

**Ce qu'il faut coder :**

```tsx
import { Bell, Search, Menu, User } from "lucide-react";
import { Input } from "@/components/ui/input";
import { Button } from "@/components/ui/button";

interface NavbarProps {
  onMenuClick: () => void;
  userName: string;
}

export function Navbar({ onMenuClick, userName }: NavbarProps) {
  return (
    <header className="h-16 bg-white border-b flex items-center justify-between px-6">
      {/* Bouton menu hamburger (mobile) */}
      <Button variant="ghost" size="icon" onClick={onMenuClick} className="md:hidden">
        <Menu />
      </Button>
      
      {/* Titre de la page */}
      <h1 className="text-xl font-semibold text-[var(--edh-blue-dark)]">
        {/* TODO: Récupérer le titre depuis la route */}
      </h1>
      
      {/* Barre de recherche */}
      <div className="flex-1 max-w-md mx-4">
        <div className="relative">
          <Search className="absolute left-3 top-1/2 -translate-y-1/2 text-gray-400" size={20} />
          <Input 
            placeholder="Rechercher..." 
            className="pl-10"
          />
        </div>
      </div>
      
      {/* Notifications + Avatar */}
      <div className="flex items-center gap-4">
        {/* Icône cloche avec badge */}
        <Button variant="ghost" size="icon" className="relative">
          <Bell />
          <span className="notification-badge">5</span>
        </Button>
        
        {/* Avatar + nom */}
        <div className="flex items-center gap-2">
          <div className="w-8 h-8 rounded-full bg-[var(--edh-orange)] flex items-center justify-center">
            <User size={16} className="text-white" />
          </div>
          <span className="text-sm font-medium">{userName}</span>
        </div>
      </div>
    </header>
  );
}
```

**Points clés :**
- [ ] Barre de recherche centrée
- [ ] Icône notifications avec badge
- [ ] Avatar utilisateur
- [ ] Bouton menu hamburger (mobile)
- [ ] Responsive

---

#### 4. `/src/app/components/DashboardLayout.tsx`

**À compléter avec Sidebar et Navbar :**

```tsx
import { Outlet } from "react-router";
import { useState, useEffect } from "react";
import { Sidebar } from "./Sidebar";
import { Navbar } from "./Navbar";
import type { Role } from "@/lib/types";

interface DashboardLayoutProps {
  role: Role;
}

export function DashboardLayout({ role }: DashboardLayoutProps) {
  const [sidebarOpen, setSidebarOpen] = useState(false);
  const [userName, setUserName] = useState("");
  
  useEffect(() => {
    const name = localStorage.getItem("userName") || "Utilisateur";
    setUserName(name);
  }, []);

  return (
    <div className="flex h-screen overflow-hidden">
      {/* Sidebar */}
      <Sidebar role={role} isOpen={sidebarOpen} onClose={() => setSidebarOpen(false)} />
      
      {/* Main content */}
      <div className="flex-1 flex flex-col overflow-hidden">
        <Navbar onMenuClick={() => setSidebarOpen(true)} userName={userName} />
        
        <main className="flex-1 overflow-y-auto bg-gray-50 p-6">
          <Outlet />
        </main>
      </div>
    </div>
  );
}
```

**Points clés :**
- [ ] Structure flex avec Sidebar + Main
- [ ] Gestion état sidebar (mobile)
- [ ] Récupération userName depuis localStorage
- [ ] Zone de contenu avec Outlet

---

#### 5. `/src/app/components/StatusBadge.tsx`

**Ce qu'il faut coder :**

```tsx
import { Badge } from "@/components/ui/badge";

interface StatusBadgeProps {
  status: "en-attente" | "en-cours" | "termine" | "assigne" | "urgent" | 
          "brouillon" | "envoyee" | "payee" | "en-retard" | 
          "actif" | "inactif" | "planifiee" | "annulee";
}

export function StatusBadge({ status }: StatusBadgeProps) {
  const config = {
    "en-attente": { label: "En attente", className: "badge-en-attente" },
    "en-cours": { label: "En cours", className: "badge-en-cours" },
    "termine": { label: "Terminé", className: "badge-termine" },
    "assigne": { label: "Assigné", className: "badge-assigne" },
    "urgent": { label: "Urgent", className: "badge-urgent" },
    // TODO: Ajouter les autres statuts
  };

  const { label, className } = config[status] || { label: status, className: "" };

  return (
    <Badge className={className}>
      {label}
    </Badge>
  );
}
```

**Points clés :**
- [ ] Configuration des couleurs par statut
- [ ] Utilise les classes CSS de custom.css
- [ ] Tous les statuts gérés

---

#### 6. `/src/app/pages/GestionUtilisateurs.tsx`

**Structure complète à coder :**

```tsx
import { useState } from "react";
import { mockUsers } from "@/lib/mockData";
import type { User } from "@/lib/types";
import { Card } from "@/components/ui/card";
import { Button } from "@/components/ui/button";
import { Input } from "@/components/ui/input";
import { Table } from "@/components/ui/table";
import { Dialog } from "@/components/ui/dialog";
import { Select } from "@/components/ui/select";
import { Plus, Pencil, Trash2 } from "lucide-react";

export function GestionUtilisateurs() {
  const [users, setUsers] = useState<User[]>(mockUsers);
  const [searchTerm, setSearchTerm] = useState("");
  const [dialogOpen, setDialogOpen] = useState(false);
  const [selectedUser, setSelectedUser] = useState<User | null>(null);

  // Filtrage
  const filteredUsers = users.filter(user => 
    user.nom.toLowerCase().includes(searchTerm.toLowerCase()) ||
    user.email.toLowerCase().includes(searchTerm.toLowerCase())
  );

  // CRUD handlers
  const handleCreate = () => {
    setSelectedUser(null);
    setDialogOpen(true);
  };

  const handleEdit = (user: User) => {
    setSelectedUser(user);
    setDialogOpen(true);
  };

  const handleDelete = (userId: string) => {
    if (confirm("Supprimer cet utilisateur ?")) {
      setUsers(users.filter(u => u.id !== userId));
    }
  };

  const handleSave = (userData: User) => {
    if (selectedUser) {
      // Modifier
      setUsers(users.map(u => u.id === userData.id ? userData : u));
    } else {
      // Créer
      const newUser = { ...userData, id: `U${Date.now()}` };
      setUsers([...users, newUser]);
    }
    setDialogOpen(false);
  };

  return (
    <div className="space-y-6">
      {/* En-tête avec bouton Ajouter */}
      {/* Barre de recherche + Filtres */}
      {/* Tableau des utilisateurs */}
      {/* Dialog Créer/Modifier */}
      
      {/* TODO: Coder le JSX complet */}
    </div>
  );
}
```

**Points clés :**
- [ ] Tableau avec toutes les colonnes
- [ ] Recherche fonctionnelle
- [ ] Boutons Modifier/Supprimer
- [ ] Dialog avec formulaire complet
- [ ] Gestion CRUD complète (state local)

---

### ✅ Checklist Développeur 2
- [ ] Login avec redirection
- [ ] Sidebar avec menus par rôle
- [ ] Navbar avec recherche
- [ ] DashboardLayout complet
- [ ] StatusBadge avec tous les statuts
- [ ] GestionUtilisateurs CRUD fonctionnel
- [ ] Responsive mobile testé
- [ ] localStorage pour auth

---

## 👨‍💻 DÉVELOPPEUR 3 : PANNES & INTERVENTIONS

### 🔨 Fichiers à coder

#### 1. `/src/app/pages/GestionPannes.tsx`

**Structure complète :**

```tsx
import { useState } from "react";
import { mockPannes, mockUsers, mockClients } from "@/lib/mockData";
import type { Panne } from "@/lib/types";
import { Card } from "@/components/ui/card";
import { Button } from "@/components/ui/button";
import { Table } from "@/components/ui/table";
import { Dialog } from "@/components/ui/dialog";
import { Select } from "@/components/ui/select";
import { StatusBadge } from "@/components/StatusBadge";
import { Plus, Filter, Search } from "lucide-react";

export function GestionPannes() {
  const [pannes, setPannes] = useState<Panne[]>(mockPannes);
  const [dialogOpen, setDialogOpen] = useState(false);
  const [filterStatus, setFilterStatus] = useState("tous");
  const [filterZone, setFilterZone] = useState("tous");
  
  // Statistiques
  const stats = {
    total: pannes.length,
    enAttente: pannes.filter(p => p.status === "en-attente").length,
    enCours: pannes.filter(p => p.status === "en-cours").length,
    termine: pannes.filter(p => p.status === "termine").length,
  };

  return (
    <div className="space-y-6">
      {/* Cartes statistiques (4 cartes) */}
      <div className="grid grid-cols-1 md:grid-cols-4 gap-4">
        {/* TODO: Cartes stats */}
      </div>
      
      {/* Filtres + Bouton Ajouter */}
      {/* Tableau des pannes */}
      {/* Dialog Créer/Modifier */}
    </div>
  );
}
```

**Points clés à coder :**
- [ ] 4 cartes statistiques en haut
- [ ] Filtres par statut et zone
- [ ] Tableau avec badges de statut
- [ ] Dialog avec formulaire complet :
  - Select client
  - Description (textarea)
  - Adresse
  - Zone (select)
  - Priorité (radio)
  - Assigner technicien (select optionnel)
- [ ] Boutons Modifier/Supprimer
- [ ] Badge priorité "urgent" rouge

---

#### 2. `/src/app/pages/GestionInterventions.tsx`

**Structure :**

```tsx
import { useState } from "react";
import { mockInterventions, mockPannes } from "@/lib/mockData";
import type { Intervention } from "@/lib/types";

export function GestionInterventions() {
  const [interventions, setInterventions] = useState<Intervention[]>(mockInterventions);
  
  return (
    <div className="space-y-6">
      {/* Filtres */}
      {/* Tableau interventions */}
      {/* Dialog détails avec timeline */}
    </div>
  );
}
```

**Points clés :**
- [ ] Tableau avec durée calculée
- [ ] Badge statut coloré
- [ ] Dialog détails avec :
  - Infos panne liée
  - Timeline visuelle (étapes)
  - Matériel utilisé (tags)
  - Coût matériel
  - Notes
- [ ] Filtres par statut et technicien

---

#### 3. `/src/app/pages/PlanificationTravaux.tsx`

**Calendrier hebdomadaire :**

```tsx
import { useState } from "react";
import { mockInterventions } from "@/lib/mockData";
import { format, addDays, startOfWeek } from "date-fns";
import { fr } from "date-fns/locale";
import { ChevronLeft, ChevronRight } from "lucide-react";

export function PlanificationTravaux() {
  const [currentWeek, setCurrentWeek] = useState(new Date());
  
  const weekStart = startOfWeek(currentWeek, { locale: fr });
  const days = Array.from({ length: 7 }, (_, i) => addDays(weekStart, i));
  
  return (
    <div className="space-y-6">
      {/* Navigation semaine */}
      <div className="flex justify-between items-center">
        <Button onClick={() => setCurrentWeek(addDays(currentWeek, -7))}>
          <ChevronLeft /> Semaine précédente
        </Button>
        <h2>{format(weekStart, "'Semaine du' d MMMM yyyy", { locale: fr })}</h2>
        <Button onClick={() => setCurrentWeek(addDays(currentWeek, 7))}>
          Semaine suivante <ChevronRight />
        </Button>
      </div>
      
      {/* Grille calendrier */}
      <div className="grid grid-cols-7 gap-2">
        {days.map(day => (
          <div key={day.toString()} className="border rounded-lg p-4">
            <h3>{format(day, "EEEE d", { locale: fr })}</h3>
            {/* Interventions du jour */}
          </div>
        ))}
      </div>
    </div>
  );
}
```

**Points clés :**
- [ ] Navigation semaine précédente/suivante
- [ ] Grille 7 jours
- [ ] Cartes interventions par jour
- [ ] Code couleur par technicien
- [ ] Filtrer par technicien (select)

---

#### 4. `/src/app/pages/technicien/Dashboard.tsx`

**Dashboard technicien :**

```tsx
import { mockInterventions, mockPannes } from "@/lib/mockData";
import { Card } from "@/components/ui/card";
import { BarChart, Bar, XAxis, YAxis, Tooltip } from "recharts";

export function TechnicienDashboard() {
  const technicienId = "U002"; // Simulé
  
  const mesInterventions = mockInterventions.filter(i => i.technicienId === technicienId);
  const mesPannes = mockPannes.filter(p => p.technicienAssigneId === technicienId);
  
  const stats = {
    aujourdhui: mesInterventions.filter(i => 
      new Date(i.dateDebut).toDateString() === new Date().toDateString()
    ).length,
    semaine: mesInterventions.length,
    terminees: mesInterventions.filter(i => i.status === "terminee").length,
    tempsMoyen: 120, // mock
  };

  return (
    <div className="space-y-6">
      {/* 4 cartes stats personnelles */}
      {/* Graphique interventions 7 derniers jours */}
      {/* Section "Mes interventions du jour" */}
      {/* Section "Pannes assignées" */}
    </div>
  );
}
```

**Points clés :**
- [ ] Stats personnelles (4 cartes)
- [ ] Graphique Bar Chart (7 jours)
- [ ] Liste interventions du jour avec boutons :
  - Démarrer
  - Terminer
  - Voir détails
- [ ] Tableau pannes assignées

---

#### 5. `/src/app/pages/chef-technicien/Dashboard.tsx`

**Dashboard chef technicien :**

```tsx
import { mockPannes, mockInterventions, mockUsers } from "@/lib/mockData";
import { PieChart, Pie, Cell, BarChart, Bar, LineChart, Line } from "recharts";

export function ChefTechnicienDashboard() {
  const stats = {
    pannesActives: mockPannes.filter(p => p.status !== "termine").length,
    nonAssignees: mockPannes.filter(p => p.status === "en-attente").length,
    interventionsEnCours: mockInterventions.filter(i => i.status === "en-cours").length,
    techniciensDispo: mockUsers.filter(u => u.role === "technicien").length,
  };
  
  // Données graphiques
  const pannesParZone = [
    { zone: "Port-au-Prince", count: 5 },
    { zone: "Pétion-Ville", count: 3 },
    // TODO: Calculer depuis mockPannes
  ];

  return (
    <div className="space-y-6">
      {/* 6 cartes stats */}
      {/* 3 graphiques :
        - Pannes par zone (Pie Chart)
        - Interventions par technicien (Bar Chart)
        - Évolution pannes 6 mois (Line Chart)
      */}
      {/* Pannes non assignées (liste avec badge rouge) */}
      {/* Performance équipe (tableau) */}
    </div>
  );
}
```

**Points clés :**
- [ ] 6 cartes stats globales
- [ ] 3 graphiques Recharts
- [ ] Liste pannes non assignées (alerte si > 0)
- [ ] Tableau performance techniciens
- [ ] Bouton "Assigner" sur chaque panne

---

### ✅ Checklist Développeur 3
- [ ] GestionPannes CRUD complet
- [ ] GestionInterventions CRUD complet
- [ ] Calendrier hebdomadaire fonctionnel
- [ ] Dashboard Technicien avec stats
- [ ] Dashboard Chef avec graphiques
- [ ] Filtres fonctionnels partout
- [ ] Badges de statut colorés
- [ ] Toutes les données mockées utilisées

---

## 👨‍💻 DÉVELOPPEUR 4 : CLIENTS, FACTURES & DASHBOARDS

### 🔨 Fichiers à coder

#### 1. `/src/app/pages/GestionClients.tsx`

**Structure complète :**

```tsx
import { useState } from "react";
import { mockClients } from "@/lib/mockData";
import type { Client } from "@/lib/types";

export function GestionClients() {
  const [clients, setClients] = useState<Client[]>(mockClients);
  
  const stats = {
    total: clients.length,
    actifs: clients.filter(c => c.statutCompte === "actif").length,
    avecSolde: clients.filter(c => c.soldeCompte > 0).length,
    nouveaux: 3, // mock
  };

  return (
    <div className="space-y-6">
      {/* 4 cartes stats */}
      {/* Filtres + Recherche */}
      {/* Tableau clients */}
      {/* Dialog Créer/Modifier */}
      {/* Dialog Détails avec onglets : Infos, Pannes, Factures */}
    </div>
  );
}
```

**Points clés :**
- [ ] 4 cartes stats
- [ ] Filtres : zone, type, statut
- [ ] Badge solde dû (si > 0)
- [ ] Dialog détails avec 3 onglets (Tabs)
- [ ] CRUD complet

---

#### 2. `/src/app/pages/Factures.tsx`

**Structure :**

```tsx
import { useState } from "react";
import { mockFactures, mockClients } from "@/lib/mockData";
import type { Facture } from "@/lib/types";

export function Factures() {
  const [factures, setFactures] = useState<Facture[]>(mockFactures);
  
  const stats = {
    total: factures.length,
    montantTotal: factures.reduce((sum, f) => sum + f.montantTtc, 0),
    payees: factures.filter(f => f.statut === "payee").length,
    enRetard: factures.filter(f => f.statut === "en-retard").length,
  };

  return (
    <div className="space-y-6">
      {/* 4 cartes stats */}
      {/* Tableau factures */}
      {/* Dialog Créer/Modifier */}
      {/* Dialog Aperçu PDF */}
    </div>
  );
}
```

**Points clés :**
- [ ] 4 cartes stats (montants en HTG)
- [ ] Calcul automatique : HT, Taxes (10%), TTC
- [ ] Dialog PDF avec mise en page professionnelle :
  - Logo EDH
  - N° facture
  - Infos client
  - Tableau détails
  - Total à payer
  - Modes de paiement
- [ ] Boutons : Télécharger PDF, Marquer comme payée

---

#### 3. `/src/app/pages/client/EspaceClient.tsx`

**Espace client avec 5 onglets :**

```tsx
import { useState } from "react";
import { Tabs, TabsList, TabsTrigger, TabsContent } from "@/components/ui/tabs";
import { mockClients, mockFactures, mockPannes } from "@/lib/mockData";
import { LineChart, Line, XAxis, YAxis, Tooltip } from "recharts";

export function EspaceClient() {
  const clientId = "C001"; // Simulé
  const client = mockClients.find(c => c.id === clientId)!;
  const mesFactures = mockFactures.filter(f => f.clientId === clientId);
  const mesPannes = mockPannes.filter(p => p.clientId === clientId);

  return (
    <div className="space-y-6">
      <h1>Bienvenue {client.prenom} {client.nom}</h1>
      
      <Tabs defaultValue="compte">
        <TabsList>
          <TabsTrigger value="compte">Mon Compte</TabsTrigger>
          <TabsTrigger value="factures">Mes Factures</TabsTrigger>
          <TabsTrigger value="pannes">Mes Pannes</TabsTrigger>
          <TabsTrigger value="consommation">Consommation</TabsTrigger>
          <TabsTrigger value="paiements">Paiements</TabsTrigger>
        </TabsList>
        
        <TabsContent value="compte">
          {/* Carte avec infos client + solde */}
        </TabsContent>
        
        <TabsContent value="factures">
          {/* Tableau factures + bouton PDF */}
        </TabsContent>
        
        <TabsContent value="pannes">
          {/* Liste pannes + bouton "Déclarer panne" */}
        </TabsContent>
        
        <TabsContent value="consommation">
          {/* Line Chart 12 mois */}
        </TabsContent>
        
        <TabsContent value="paiements">
          {/* Tableau paiements + bouton "Payer" */}
        </TabsContent>
      </Tabs>
    </div>
  );
}
```

**Points clés :**
- [ ] 5 onglets fonctionnels
- [ ] Graphique consommation (données mock)
- [ ] Dialog "Déclarer panne"
- [ ] Dialog "Paiement" simulé
- [ ] Afficher solde en grand

---

#### 4. `/src/app/pages/admin/Dashboard.tsx`

**Dashboard admin complet :**

```tsx
import { mockPannes, mockClients, mockFactures, mockInterventions } from "@/lib/mockData";
import { LineChart, PieChart, BarChart } from "recharts";

export function AdminDashboard() {
  const stats = {
    totalClients: mockClients.length,
    pannesActives: mockPannes.filter(p => p.status !== "termine").length,
    interventionsEnCours: mockInterventions.filter(i => i.status === "en-cours").length,
    revenusMois: 125000, // mock
    facturesImpayees: mockFactures.filter(f => f.statut === "en-retard").length,
    utilisateursActifs: 8,
  };

  return (
    <div className="space-y-6">
      {/* 6 cartes KPIs */}
      
      {/* 4 graphiques en grille 2x2 */}
      <div className="grid grid-cols-2 gap-6">
        {/* Line Chart: Évolution pannes 6 mois */}
        {/* Pie Chart: Pannes par zone */}
        {/* Bar Chart: Revenus mensuels */}
        {/* Bar Chart: Performance techniciens */}
      </div>
      
      {/* 2 colonnes : Pannes urgentes | Factures en retard */}
    </div>
  );
}
```

**Points clés :**
- [ ] 6 cartes KPIs
- [ ] 4 graphiques Recharts
- [ ] 2 listes : pannes urgentes + factures en retard
- [ ] Boutons actions rapides

---

#### 5. `/src/app/pages/agent/Dashboard.tsx`

**Dashboard agent :**

```tsx
import { useState } from "react";
import { mockPannes, mockClients } from "@/lib/mockData";
import { Button } from "@/components/ui/button";
import { Select } from "@/components/ui/select";
import { Textarea } from "@/components/ui/textarea";

export function AgentDashboard() {
  const [selectedClient, setSelectedClient] = useState("");
  const [description, setDescription] = useState("");

  const handleCreatePanne = () => {
    // Simuler création
    alert("Panne créée et technicien notifié !");
  };

  return (
    <div className="space-y-6">
      {/* 4 cartes stats */}
      
      {/* Formulaire rapide "Créer panne" */}
      <Card>
        <CardHeader>
          <CardTitle>Créer une panne rapidement</CardTitle>
        </CardHeader>
        <CardContent>
          <div className="space-y-4">
            <Select value={selectedClient} onValueChange={setSelectedClient}>
              {/* Liste clients */}
            </Select>
            <Textarea placeholder="Description rapide..." />
            <Button onClick={handleCreatePanne}>Créer & Notifier</Button>
          </div>
        </CardContent>
      </Card>
      
      {/* Tableau pannes récentes */}
    </div>
  );
}
```

**Points clés :**
- [ ] 4 cartes stats
- [ ] Formulaire rapide création panne
- [ ] Autocomplete client
- [ ] Toast de confirmation

---

#### 6. `/src/app/pages/Notifications.tsx`

**Centre de notifications :**

```tsx
import { useState } from "react";
import { mockNotifications } from "@/lib/mockData";
import type { Notification } from "@/lib/types";
import { Bell, CheckCircle, AlertCircle, FileText } from "lucide-react";

export function Notifications() {
  const [notifications, setNotifications] = useState<Notification[]>(mockNotifications);
  const [filter, setFilter] = useState("tous");
  
  const handleMarkAsRead = (id: string) => {
    setNotifications(notifications.map(n => 
      n.id === id ? { ...n, lue: true } : n
    ));
  };
  
  const handleMarkAllAsRead = () => {
    setNotifications(notifications.map(n => ({ ...n, lue: true })));
  };

  return (
    <div className="space-y-6">
      <div className="flex justify-between items-center">
        <h1>Notifications</h1>
        <Button onClick={handleMarkAllAsRead}>Tout marquer comme lu</Button>
      </div>
      
      {/* Filtres */}
      {/* Liste notifications */}
    </div>
  );
}
```

**Points clés :**
- [ ] Liste notifications avec icônes
- [ ] Filtre par type
- [ ] Temps relatif ("il y a 5 min")
- [ ] Badge "Non lu"
- [ ] Fond coloré si non lue
- [ ] Bouton X pour supprimer

---

### ✅ Checklist Développeur 4
- [ ] GestionClients CRUD complet
- [ ] Factures CRUD + PDF
- [ ] EspaceClient 5 onglets
- [ ] Dashboard Admin avec graphiques
- [ ] Dashboard Agent avec formulaire rapide
- [ ] Notifications complètes
- [ ] Tous les graphiques fonctionnels
- [ ] Calculs factures corrects

---

## 📊 RÉSUMÉ FINAL

| Dev | Pages à coder | Composants | Graphiques | Difficulté |
|-----|---------------|------------|------------|------------|
| **Dev 1** | 0 | 0 | 0 | ⭐⭐ (CSS) |
| **Dev 2** | 2 | 3 | 0 | ⭐⭐⭐ |
| **Dev 3** | 5 | 1 | 2 | ⭐⭐⭐⭐ |
| **Dev 4** | 6 | 2 | 5 | ⭐⭐⭐⭐⭐ |

---

## 🎯 ORDRE DE DÉVELOPPEMENT RECOMMANDÉ

### Semaine 1 : Fondations
1. **Dev 1** : Terminer tout le CSS
2. **Dev 2** : Login + Sidebar + Navbar
3. **Dev 3** : Commencer GestionPannes
4. **Dev 4** : Commencer GestionClients

### Semaine 2 : CRUD
1. **Dev 2** : GestionUtilisateurs
2. **Dev 3** : GestionPannes + GestionInterventions
3. **Dev 4** : GestionClients + Factures

### Semaine 3 : Dashboards
1. **Dev 3** : Tous les dashboards techniciens
2. **Dev 4** : Dashboard Admin + Agent + EspaceClient

### Semaine 4 : Finitions
1. **Tous** : Tests, bugs, responsive
2. **Dev 3** : Planification (calendrier)
3. **Dev 4** : Notifications + graphiques

---

## ✅ CRITÈRES DE VALIDATION

Chaque développeur doit valider :
- [ ] Pas d'erreurs console
- [ ] Données mock affichées
- [ ] Responsive mobile/tablette
- [ ] Couleurs EDH respectées
- [ ] Navigation fonctionnelle
- [ ] Formulaires complets
- [ ] Boutons fonctionnels

---

**Bonne chance à toute l'équipe ! 🚀**

*Document créé le 4 avril 2026*
