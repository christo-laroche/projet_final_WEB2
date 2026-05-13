# ⚡ DÉMARRAGE RAPIDE - 5 MINUTES

## 🎯 Pour commencer immédiatement

### ✅ Étape 1 : Installation (2 minutes)

```bash
# 1. Ouvrir un terminal dans le dossier du projet
cd plateforme-edh

# 2. Installer les dépendances
pnpm install

# 3. Lancer le serveur
pnpm dev
```

**➡️ Ouvrir dans le navigateur : `http://localhost:5173`**

---

### ✅ Étape 2 : Tester la connexion (1 minute)

1. Page de connexion s'affiche avec logo EDH
2. Entrer n'importe quel email et mot de passe
3. Choisir un rôle dans la liste (ex: Admin)
4. Cliquer "Se connecter"
5. **Vous êtes redirigé vers le dashboard !**

**✅ Ça marche ! La navigation est configurée.**

---

### ✅ Étape 3 : Explorer les données (1 minute)

```bash
# Ouvrir le fichier des données mock
src/lib/mockData.ts
```

**Vous y trouverez :**
- 8 utilisateurs complets
- 8 clients complets
- 8 pannes complètes
- 6 interventions complètes
- 8 factures complètes
- 8 notifications complètes

**✅ Toutes les données sont prêtes à utiliser !**

---

### ✅ Étape 4 : Lire votre attribution (1 minute)

```bash
# Ouvrir le fichier des attributions
ATTRIBUTIONS_DETAILLEES.md
```

**Chercher votre partie :**
- **Développeur 1** (CSS) : Page 1
- **Développeur 2** (Auth) : Page 5
- **Développeur 3** (Pannes) : Page 16
- **Développeur 4** (Clients) : Page 31

**✅ Vous savez exactement quoi faire !**

---

## 🚀 Commencer à coder

### Pour Développeur 1 (CSS)

```bash
# Ouvrir ces fichiers
src/styles/theme.css      # ✅ Déjà complet
src/styles/custom.css     # ✅ Déjà complet
src/styles/fonts.css      # 🔨 À créer
```

**Votre tâche principale :**
```css
/* Créer src/styles/fonts.css */
@import url('https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap');

body {
  font-family: 'Inter', sans-serif;
}
```

**C'est presque tout ! Le reste est déjà fait.**

---

### Pour Développeur 2 (Auth & Layout)

```bash
# Page Login déjà complète !
src/app/pages/Login.tsx   # ✅ Rien à faire

# Créer ces 2 composants (exemples dans GUIDE_COMPOSANTS.md)
src/app/components/Sidebar.tsx   # 🔨 À créer
src/app/components/Navbar.tsx    # 🔨 À créer
```

**Première tâche : Créer Sidebar.tsx**

Ouvrir `GUIDE_COMPOSANTS.md` et copier l'exemple "Sidebar"

---

### Pour Développeur 3 (Pannes)

```bash
# Commencer par la page la plus simple
src/app/pages/GestionPannes.tsx
```

**Code de démarrage :**
```tsx
import { useState } from "react";
import { mockPannes } from "@/lib/mockData";
import type { Panne } from "@/lib/types";

export function GestionPannes() {
  const [pannes, setPannes] = useState<Panne[]>(mockPannes);
  
  return (
    <div className="space-y-6">
      <h1>Gestion des Pannes</h1>
      
      {/* Afficher les pannes */}
      {pannes.map(panne => (
        <div key={panne.id}>
          {panne.id} - {panne.clientNom}
        </div>
      ))}
    </div>
  );
}
```

**✅ Vos données s'affichent ! Maintenant ajouter le tableau...**

---

### Pour Développeur 4 (Clients)

```bash
# Commencer par la page la plus simple
src/app/pages/GestionClients.tsx
```

**Code de démarrage :**
```tsx
import { useState } from "react";
import { mockClients } from "@/lib/mockData";
import type { Client } from "@/lib/types";

export function GestionClients() {
  const [clients, setClients] = useState<Client[]>(mockClients);
  
  return (
    <div className="space-y-6">
      <h1>Gestion des Clients</h1>
      
      {/* Afficher les clients */}
      {clients.map(client => (
        <div key={client.id}>
          {client.numeroCompte} - {client.nom} {client.prenom}
        </div>
      ))}
    </div>
  );
}
```

**✅ Vos données s'affichent ! Maintenant ajouter le tableau...**

---

## 📚 Documents essentiels

### 1️⃣ Lire EN PREMIER
**`README_PROTOTYPE.md`** - Vue d'ensemble complète

### 2️⃣ Lire pour VOTRE PARTIE
**`ATTRIBUTIONS_DETAILLEES.md`** - Instructions détaillées

### 3️⃣ Utiliser PENDANT LE CODE
**`GUIDE_COMPOSANTS.md`** - Exemples copy-paste

---

## 🎨 Utiliser les composants UI

### Importer un composant
```tsx
import { Button } from "@/components/ui/button";
import { Card, CardHeader, CardTitle, CardContent } from "@/components/ui/card";
import { Input } from "@/components/ui/input";
```

### Créer une carte
```tsx
<Card>
  <CardHeader>
    <CardTitle>Mon titre</CardTitle>
  </CardHeader>
  <CardContent>
    <p>Mon contenu</p>
  </CardContent>
</Card>
```

### Créer un bouton orange EDH
```tsx
<Button 
  className="btn-edh-primary"
  onClick={() => alert('Clic !')}
>
  Mon bouton
</Button>
```

**Plus d'exemples dans `GUIDE_COMPOSANTS.md` !**

---

## 🎯 Workflow recommandé

### Jour 1 : Setup & Exploration
1. ✅ Installer le projet
2. ✅ Lancer `pnpm dev`
3. ✅ Tester la connexion
4. ✅ Explorer les données mock
5. ✅ Lire sa partie dans la documentation

### Jour 2-3 : Première page
1. Créer la structure de base
2. Afficher les données mockées
3. Ajouter le tableau
4. Tester

### Jour 4-10 : Autres pages
1. Copier la structure de la première page
2. Adapter aux données spécifiques
3. Ajouter les fonctionnalités (CRUD)
4. Tester

### Jour 11-14 : Finitions
1. Ajouter les graphiques
2. Tester le responsive
3. Corriger les bugs
4. Peaufiner le design

---

## 💡 Astuces

### Astuce 1 : Console du navigateur
Appuyer sur `F12` pour ouvrir la console et voir les erreurs

### Astuce 2 : Auto-import dans VS Code
Taper le nom d'un composant, VS Code propose l'import automatique

### Astuce 3 : Rechargement automatique
Le navigateur se recharge automatiquement quand vous sauvegardez un fichier

### Astuce 4 : Copier-coller
N'hésitez pas à copier les exemples de `GUIDE_COMPOSANTS.md` !

### Astuce 5 : Tester souvent
Tester après chaque petite modification pour trouver les erreurs rapidement

---

## 🐛 Erreurs courantes

### Erreur : "Cannot find module '@/lib/mockData'"
**Solution :** Vérifier l'import
```tsx
import { mockPannes } from "@/lib/mockData";
```

### Erreur : "Property 'map' does not exist"
**Solution :** Vérifier le type
```tsx
const [pannes, setPannes] = useState<Panne[]>(mockPannes);
```

### Erreur : "Module not found"
**Solution :** Réinstaller
```bash
pnpm install
```

### Page blanche
**Solution :** Ouvrir la console (F12) et regarder l'erreur

---

## ✅ Checklist première session

- [ ] Projet installé (`pnpm install`)
- [ ] Serveur lancé (`pnpm dev`)
- [ ] Page de connexion fonctionne
- [ ] J'ai testé tous les rôles
- [ ] J'ai ouvert `mockData.ts`
- [ ] J'ai lu ma partie dans `ATTRIBUTIONS_DETAILLEES.md`
- [ ] J'ai ouvert `GUIDE_COMPOSANTS.md`
- [ ] Je sais quoi faire en premier
- [ ] J'ai créé mon premier fichier
- [ ] Mes données s'affichent

---

## 🎉 Vous êtes prêt !

**Tout est en place pour réussir ce projet.**

### En résumé
- ✅ 70% du code déjà fait
- ✅ Données mockées complètes
- ✅ Documentation exhaustive
- ✅ Exemples partout
- ✅ Support complet

### En cas de problème
1. Lire la documentation
2. Regarder les exemples
3. Tester avec console.log()
4. Demander à l'équipe

---

**BON CODE ! 🚀**

*Guide créé pour démarrer en 5 minutes*
*Prototype EDH v1.0.0*
