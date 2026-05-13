# 📦 INSTRUCTIONS DE TÉLÉCHARGEMENT

## ✅ Le prototype est prêt !

Tous les fichiers ont été créés et sont disponibles dans ce projet.

---

## 📥 Comment télécharger le prototype complet

### **Option 1 : Télécharger depuis Figma Make**

1. Cliquez sur le bouton **"Download"** ou **"Export"** dans l'interface Figma Make
2. Choisissez **"Download as ZIP"**
3. Le fichier ZIP contiendra tout le code source

### **Option 2 : Cloner avec Git (si disponible)**

```bash
git clone [URL_DU_REPO]
cd plateforme-edh
```

---

## 📂 Contenu du prototype

```
plateforme-edh/
├── README_PROTOTYPE.md          # ⭐ LIRE EN PREMIER
├── ATTRIBUTIONS_DETAILLEES.md   # Qui fait quoi (détaillé)
├── GUIDE_COMPOSANTS.md          # Exemples de code
├── package.json                 # Dépendances
├── src/
│   ├── app/
│   │   ├── App.tsx             # ✅ Complet
│   │   ├── routes.tsx          # ✅ Complet
│   │   ├── components/
│   │   │   ├── DashboardLayout.tsx  # 🔨 À compléter
│   │   │   ├── StatusBadge.tsx      # 🔨 À compléter
│   │   │   └── ui/                  # ✅ Tous les composants UI
│   │   └── pages/
│   │       ├── Login.tsx                    # 🔨 À compléter
│   │       ├── GestionPannes.tsx            # 🔨 À compléter
│   │       ├── GestionInterventions.tsx     # 🔨 À compléter
│   │       ├── GestionClients.tsx           # 🔨 À compléter
│   │       ├── Factures.tsx                 # 🔨 À compléter
│   │       ├── GestionUtilisateurs.tsx      # 🔨 À compléter
│   │       ├── PlanificationTravaux.tsx     # 🔨 À compléter
│   │       ├── Notifications.tsx            # 🔨 À compléter
│   │       ├── admin/Dashboard.tsx          # 🔨 À compléter
│   │       ├── technicien/Dashboard.tsx     # 🔨 À compléter
│   │       ├── chef-technicien/Dashboard.tsx # 🔨 À compléter
│   │       ├── agent/Dashboard.tsx          # 🔨 À compléter
│   │       └── client/EspaceClient.tsx      # 🔨 À compléter
│   ├── lib/
│   │   ├── types.ts            # ✅ Tous les types TypeScript
│   │   └── mockData.ts         # ✅ Toutes les données mock
│   ├── styles/
│   │   ├── theme.css           # ✅ Variables CSS EDH
│   │   ├── custom.css          # ✅ Classes CSS EDH
│   │   ├── fonts.css           # 🔨 À compléter
│   │   └── index.css           # ✅ Import tous les CSS
│   └── imports/
│       └── edh.jpg             # ✅ Logo EDH
└── vite.config.ts              # ✅ Configuration
```

**Légende :**
- ✅ = Fichier complet et prêt
- 🔨 = Fichier à compléter par les développeurs

---

## 🚀 Installation après téléchargement

### 1. Installer les dépendances
```bash
cd plateforme-edh
pnpm install
```

*Si vous n'avez pas pnpm :*
```bash
npm install -g pnpm
```

### 2. Lancer le serveur de développement
```bash
pnpm dev
```

Le site sera accessible sur : `http://localhost:5173`

### 3. Build pour production
```bash
pnpm build
```

---

## 📖 Documents à lire dans l'ordre

1. **`README_PROTOTYPE.md`** - Vue d'ensemble du projet
2. **`ATTRIBUTIONS_DETAILLEES.md`** - Qui fait quoi exactement
3. **`GUIDE_COMPOSANTS.md`** - Exemples de code pour tous les composants

---

## 👥 Répartition du travail

### **DÉVELOPPEUR 1 (VOUS) : CSS & DESIGN**
📁 Dossier : `/src/styles/`
- Compléter `fonts.css`
- Optimiser le responsive
- Tester les animations

### **DÉVELOPPEUR 2 : AUTHENTIFICATION & LAYOUT**
📁 Fichiers principaux :
- `/src/app/pages/Login.tsx`
- `/src/app/components/Sidebar.tsx` (à créer)
- `/src/app/components/Navbar.tsx` (à créer)
- `/src/app/components/DashboardLayout.tsx`
- `/src/app/pages/GestionUtilisateurs.tsx`

### **DÉVELOPPEUR 3 : PANNES & INTERVENTIONS**
📁 Fichiers principaux :
- `/src/app/pages/GestionPannes.tsx`
- `/src/app/pages/GestionInterventions.tsx`
- `/src/app/pages/PlanificationTravaux.tsx`
- `/src/app/pages/technicien/Dashboard.tsx`
- `/src/app/pages/chef-technicien/Dashboard.tsx`

### **DÉVELOPPEUR 4 : CLIENTS, FACTURES & DASHBOARDS**
📁 Fichiers principaux :
- `/src/app/pages/GestionClients.tsx`
- `/src/app/pages/Factures.tsx`
- `/src/app/pages/Notifications.tsx`
- `/src/app/pages/admin/Dashboard.tsx`
- `/src/app/pages/agent/Dashboard.tsx`
- `/src/app/pages/client/EspaceClient.tsx`

---

## 🎯 Données Mock disponibles

Dans `/src/lib/mockData.ts` :

- **8 utilisateurs** (tous rôles)
- **8 clients** (résidentiel + commercial)
- **8 pannes** (tous statuts)
- **6 interventions**
- **8 factures** (tous statuts)
- **8 notifications**

**Exemple d'utilisation :**
```tsx
import { mockPannes, mockClients } from "@/lib/mockData";
import type { Panne, Client } from "@/lib/types";

function MaPage() {
  const [pannes, setPannes] = useState<Panne[]>(mockPannes);
  // ...
}
```

---

## 🎨 Variables CSS EDH disponibles

```css
/* Dans tout votre code CSS ou style inline */
var(--edh-orange)      /* #F5A623 */
var(--edh-blue-dark)   /* #1A3A5C */
var(--edh-blue)        /* #5B9BD5 */
var(--edh-green)       /* #4CAF50 */

/* Statuts */
var(--status-attente)   /* Orange */
var(--status-en-cours)  /* Bleu */
var(--status-termine)   /* Vert */
var(--status-urgent)    /* Rouge */
```

**Exemple :**
```tsx
<div style={{ backgroundColor: "var(--edh-orange)", color: "white" }}>
  EDH
</div>
```

---

## 🛠️ Commandes utiles

```bash
# Lancer le dev server
pnpm dev

# Build pour production
pnpm build

# Vérifier les erreurs TypeScript
pnpm tsc --noEmit

# Installer un nouveau package
pnpm add nom-du-package
```

---

## 🐛 Résolution des problèmes courants

### Erreur : "Module not found"
```bash
pnpm install
```

### Erreur : "Cannot find name 'mockPannes'"
Vérifier l'import :
```tsx
import { mockPannes } from "@/lib/mockData";
```

### Les styles ne s'appliquent pas
Vérifier que `/src/styles/custom.css` est importé dans `index.css`

### Erreur de navigation
Vérifier que `react-router` est bien utilisé (pas `react-router-dom`)

---

## 📞 Support

En cas de problème :
1. Lire les 3 documents README
2. Vérifier les exemples dans `GUIDE_COMPOSANTS.md`
3. Vérifier que toutes les dépendances sont installées
4. Vérifier la console du navigateur pour les erreurs

---

## ✅ Checklist avant de commencer

- [ ] Prototype téléchargé et dézippé
- [ ] `README_PROTOTYPE.md` lu complètement
- [ ] `ATTRIBUTIONS_DETAILLEES.md` lu pour votre partie
- [ ] `GUIDE_COMPOSANTS.md` parcouru
- [ ] `pnpm install` exécuté avec succès
- [ ] `pnpm dev` fonctionne, site accessible
- [ ] Données mock explorées dans `/src/lib/mockData.ts`
- [ ] Types explorés dans `/src/lib/types.ts`
- [ ] Éditeur de code configuré (VS Code recommandé)

---

## 🎓 Rappel des objectifs

### Objectif du projet
Créer une plateforme web complète de gestion pour EDH (Électricité d'Haïti) avec :
- 5 rôles utilisateurs
- Design corporate aux couleurs EDH
- Interface responsive
- Données mockées (pas de backend)

### Critères de réussite
- ✅ Design cohérent avec les couleurs EDH
- ✅ Navigation fonctionnelle par rôle
- ✅ Tous les CRUD fonctionnels
- ✅ Graphiques affichent des données
- ✅ Responsive sur mobile
- ✅ Pas d'erreurs console

---

## 🚀 C'est parti !

Votre équipe a tout ce qu'il faut pour réussir ce projet :
- ✅ Structure complète du projet
- ✅ Toutes les données mockées
- ✅ Tous les types TypeScript
- ✅ Tous les composants UI
- ✅ Variables CSS EDH
- ✅ Exemples de code
- ✅ Documentation détaillée

**Bonne chance à toute l'équipe ! 🎉**

---

*Version du prototype : 1.0.0*
*Date : 4 avril 2026*
*Créé avec Figma Make*
