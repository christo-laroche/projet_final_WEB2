# 🔌 Plateforme Zéro Papier EDH - Prototype Complet

## 📋 Description

Prototype complet de la plateforme web pour **Électricité d'Haïti (EDH)** permettant la digitalisation de toutes les opérations de gestion des pannes, interventions, clients et factures.

### 🎨 Caractéristiques du design

- **Couleurs officielles EDH** : Orange (#F5A623), Bleu marine (#1A3A5C), Bleu (#5B9BD5), Vert (#4CAF50)
- **Interface corporate et institutionnelle**
- **5 rôles utilisateurs** avec tableaux de bord personnalisés
- **Navigation par sidebar** avec menu contextuel selon le rôle
- **Responsive design** (Desktop, Tablette, Mobile)

---

## 👥 Répartition du Travail (4 Développeurs)

### 👨‍💻 **DÉVELOPPEUR 1 : CSS & DESIGN** ✅ VOUS

**Responsabilités :**
- Tout le CSS et les styles
- Thème EDH et couleurs
- Responsive design
- Animations et transitions
- Logo et polices

**Fichiers à gérer :**
```
/src/styles/
├── theme.css    # Variables CSS EDH (DÉJÀ CRÉÉ)
├── custom.css   # Classes personnalisées (DÉJÀ CRÉÉ)
├── fonts.css    # Imports polices
└── globals.css  # Styles globaux
```

**Tâches :**
1. ✅ Variables CSS EDH définies dans `theme.css`
2. ✅ Classes utilitaires dans `custom.css`
3. Optimiser le responsive design
4. Créer animations supplémentaires si nécessaire
5. Gérer les polices dans `fonts.css`

---

### 👨‍💻 **DÉVELOPPEUR 2 : AUTHENTIFICATION & LAYOUT**

**Responsabilités :**
- Page de connexion
- Layout principal (DashboardLayout + Sidebar)
- Navigation et routing
- Gestion des utilisateurs

**Fichiers à créer/modifier :**
```
/src/app/pages/
├── Login.tsx                    # À COMPLÉTER
└── GestionUtilisateurs.tsx      # À COMPLÉTER

/src/app/components/
├── DashboardLayout.tsx          # À COMPLÉTER
├── Sidebar.tsx                  # À CRÉER
├── Navbar.tsx                   # À CRÉER
└── StatusBadge.tsx              # À COMPLÉTER
```

**Données disponibles :**
- `mockUsers` dans `/src/lib/mockData.ts`
- Types dans `/src/lib/types.ts`

**Ce qu'il faut coder :**
1. **Login.tsx** : Formulaire + choix de rôle + redirection
2. **DashboardLayout.tsx** : Structure avec Sidebar et Navbar
3. **Sidebar.tsx** : Menu latéral avec navigation par rôle
4. **Navbar.tsx** : Barre du haut avec recherche et notifications
5. **GestionUtilisateurs.tsx** : CRUD complet des utilisateurs
6. **StatusBadge.tsx** : Badge coloré selon statut

---

### 👨‍💻 **DÉVELOPPEUR 3 : PANNES & INTERVENTIONS**

**Responsabilités :**
- Gestion des pannes
- Gestion des interventions
- Planification (calendrier)
- Dashboards techniciens

**Fichiers à créer/modifier :**
```
/src/app/pages/
├── GestionPannes.tsx                # À COMPLÉTER
├── GestionInterventions.tsx         # À COMPLÉTER
└── PlanificationTravaux.tsx         # À COMPLÉTER

/src/app/pages/technicien/
└── Dashboard.tsx                    # À COMPLÉTER

/src/app/pages/chef-technicien/
└── Dashboard.tsx                    # À COMPLÉTER
```

**Données disponibles :**
- `mockPannes` dans `/src/lib/mockData.ts`
- `mockInterventions` dans `/src/lib/mockData.ts`
- `mockUsers` (techniciens)

**Ce qu'il faut coder :**
1. **GestionPannes.tsx** : Tableau + CRUD + filtres + assignation
2. **GestionInterventions.tsx** : Tableau + CRUD + détails
3. **PlanificationTravaux.tsx** : Calendrier hebdomadaire
4. **Dashboard Technicien** : Stats perso + interventions du jour
5. **Dashboard Chef Technicien** : Stats équipe + pannes non assignées

---

### 👨‍💻 **DÉVELOPPEUR 4 : CLIENTS, FACTURES & NOTIFICATIONS**

**Responsabilités :**
- Gestion des clients
- Gestion des factures
- Espace client
- Dashboards Admin et Agent
- Notifications

**Fichiers à créer/modifier :**
```
/src/app/pages/
├── GestionClients.tsx           # À COMPLÉTER
├── Factures.tsx                 # À COMPLÉTER
├── Notifications.tsx            # À COMPLÉTER

/src/app/pages/admin/
└── Dashboard.tsx                # À COMPLÉTER

/src/app/pages/agent/
└── Dashboard.tsx                # À COMPLÉTER

/src/app/pages/client/
└── EspaceClient.tsx             # À COMPLÉTER
```

**Données disponibles :**
- `mockClients` dans `/src/lib/mockData.ts`
- `mockFactures` dans `/src/lib/mockData.ts`
- `mockNotifications` dans `/src/lib/mockData.ts`

**Ce qu'il faut coder :**
1. **GestionClients.tsx** : CRUD complet clients
2. **Factures.tsx** : CRUD factures + génération PDF
3. **EspaceClient.tsx** : 5 onglets (Infos, Factures, Pannes, Consommation, Paiements)
4. **Dashboard Admin** : Vue d'ensemble + graphiques
5. **Dashboard Agent** : Formulaire rapide création panne
6. **Notifications.tsx** : Liste notifications + filtres

---

## 🚀 Installation & Lancement

```bash
# Installer les dépendances (si pas déjà fait)
pnpm install

# Lancer le serveur de développement
pnpm dev

# Build pour production
pnpm build
```

---

## 📂 Structure du Projet

```
/src/
├── app/
│   ├── App.tsx                      # Point d'entrée ✅
│   ├── routes.tsx                   # Configuration routes ✅
│   ├── components/
│   │   ├── DashboardLayout.tsx      # Layout principal 🔨
│   │   ├── Sidebar.tsx              # Menu latéral ❌
│   │   ├── Navbar.tsx               # Barre du haut ❌
│   │   ├── StatusBadge.tsx          # Badge statut 🔨
│   │   └── ui/                      # Composants UI ✅
│   └── pages/
│       ├── Login.tsx                # Page connexion 🔨
│       ├── GestionPannes.tsx        # CRUD pannes 🔨
│       ├── GestionInterventions.tsx # CRUD interventions 🔨
│       ├── GestionClients.tsx       # CRUD clients 🔨
│       ├── Factures.tsx             # CRUD factures 🔨
│       ├── GestionUtilisateurs.tsx  # CRUD utilisateurs 🔨
│       ├── PlanificationTravaux.tsx # Calendrier 🔨
│       ├── Notifications.tsx        # Notifications 🔨
│       ├── admin/
│       │   └── Dashboard.tsx        # Dashboard admin 🔨
│       ├── technicien/
│       │   └── Dashboard.tsx        # Dashboard technicien 🔨
│       ├── chef-technicien/
│       │   └── Dashboard.tsx        # Dashboard chef 🔨
│       ├── agent/
│       │   └── Dashboard.tsx        # Dashboard agent 🔨
│       └── client/
│           └── EspaceClient.tsx     # Espace client 🔨
│
├── lib/
│   ├── types.ts                     # Types TypeScript ✅
│   └── mockData.ts                  # Données mock ✅
│
├── styles/
│   ├── theme.css                    # Variables EDH ✅
│   ├── custom.css                   # Classes CSS EDH ✅
│   ├── fonts.css                    # Polices 🔨
│   └── globals.css                  # Styles globaux 🔨
│
└── imports/
    └── edh.jpg                      # Logo EDH ✅
```

**Légende :**
- ✅ Fichier complet
- 🔨 Fichier à compléter
- ❌ Fichier à créer

---

## 🎯 Rôles et Accès

| Rôle | Route | Pages accessibles |
|------|-------|-------------------|
| **Admin** | `/admin` | Dashboard, Pannes, Interventions, Clients, Factures, Utilisateurs, Planning, Notifications |
| **Technicien** | `/technicien` | Dashboard, Mes Interventions, Notifications |
| **Chef Technicien** | `/chef-technicien` | Dashboard, Pannes, Interventions, Planning, Notifications |
| **Agent Service Client** | `/agent` | Dashboard, Pannes, Clients, Factures, Notifications |
| **Client** | `/client` | Espace Client, Notifications |

---

## 📦 Packages Utilisés

```json
{
  "react-router": "Navigation",
  "lucide-react": "Icônes",
  "recharts": "Graphiques",
  "date-fns": "Gestion dates",
  "sonner": "Notifications toast",
  "@radix-ui/react-*": "Composants UI",
  "tailwindcss": "Styles CSS"
}
```

---

## 🎨 Variables CSS EDH Disponibles

```css
/* Couleurs principales */
--edh-orange: #F5A623
--edh-blue-dark: #1A3A5C
--edh-blue: #5B9BD5
--edh-green: #4CAF50

/* Statuts */
--status-attente: #F5A623
--status-en-cours: #5B9BD5
--status-termine: #4CAF50
--status-urgent: #EF4444
--status-assigne: #9333EA
```

---

## 🔑 Données Mock Disponibles

Dans `/src/lib/mockData.ts` :

- **`mockUsers`** : 8 utilisateurs (tous rôles)
- **`mockClients`** : 8 clients (résidentiel + commercial)
- **`mockPannes`** : 8 pannes (tous statuts)
- **`mockInterventions`** : 6 interventions
- **`mockFactures`** : 8 factures (tous statuts)
- **`mockNotifications`** : 8 notifications

**Importer les données :**
```tsx
import { mockPannes, mockUsers, mockClients } from "@/lib/mockData";
```

---

## 🛠️ Convention de Nommage

- **Fichiers** : `PascalCase` (`GestionPannes.tsx`)
- **Composants** : `PascalCase` (`StatusBadge`)
- **Fonctions** : `camelCase` (`handleSubmit`)
- **Variables** : `camelCase` (`isLoading`)
- **Constantes** : `UPPER_SNAKE_CASE` (`EDH_COLORS`)
- **Classes CSS** : `kebab-case` (`badge-en-attente`)

---

## 📝 Exemple de Code

### Import des données mock
```tsx
import { mockPannes } from "@/lib/mockData";
import type { Panne } from "@/lib/types";

export function GestionPannes() {
  const [pannes, setPannes] = useState<Panne[]>(mockPannes);
  
  return (
    <div>
      {pannes.map(panne => (
        <div key={panne.id}>{panne.description}</div>
      ))}
    </div>
  );
}
```

### Utilisation des composants UI
```tsx
import { Card, CardHeader, CardTitle, CardContent } from "@/components/ui/card";
import { Button } from "@/components/ui/button";

<Card>
  <CardHeader>
    <CardTitle>Titre</CardTitle>
  </CardHeader>
  <CardContent>
    <Button>Cliquer</Button>
  </CardContent>
</Card>
```

---

## 🎯 Checklist de Démarrage

### Pour chaque développeur :

1. [ ] Lire ce README complètement
2. [ ] Identifier vos fichiers à créer/modifier
3. [ ] Explorer `/src/lib/mockData.ts` pour voir les données
4. [ ] Explorer `/src/lib/types.ts` pour voir les types
5. [ ] Lancer `pnpm dev` et tester le prototype
6. [ ] Commencer par les composants les plus simples
7. [ ] Tester sur Desktop, Tablette et Mobile

---

## 🐛 Débogage

### Problème de navigation ?
Vérifier que le rôle est bien défini dans `localStorage` :
```tsx
localStorage.setItem('userRole', 'admin');
```

### Données ne s'affichent pas ?
Vérifier l'import des données mock :
```tsx
import { mockPannes } from "@/lib/mockData";
console.log(mockPannes); // Doit afficher le tableau
```

### Styles ne s'appliquent pas ?
Vérifier que `/src/styles/custom.css` est importé dans `index.css` ou `globals.css`

---

## 📞 Support

Pour toute question, vérifier :
1. **Ce README**
2. **Le fichier `ATTRIBUTIONS.md`** (répartition détaillée)
3. **Les types** dans `/src/lib/types.ts`
4. **Les données mock** dans `/src/lib/mockData.ts`

---

## ✅ Critères de Succès

- [ ] Login fonctionnel avec redirection par rôle
- [ ] Navigation complète avec Sidebar
- [ ] Tous les CRUD fonctionnels
- [ ] Dashboards affichent les statistiques
- [ ] Graphiques affichent des données
- [ ] Design responsive sur mobile
- [ ] Toutes les couleurs EDH respectées
- [ ] Pas d'erreurs console

---

**Bonne chance à toute l'équipe ! 🚀**

Date de création : 4 avril 2026
Version : 1.0.0
