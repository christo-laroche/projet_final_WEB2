# EDH — Plateforme Zéro Papier

Application React + Vite + Supabase pour la gestion des employés et services de l'Électricité d'Haïti.

---

## 🗄️ Étape 1 — Configurer la base de données Supabase

1. Va sur [supabase.com](https://supabase.com) → ton projet
2. Clique sur **SQL Editor** dans le menu gauche
3. Clique sur **New query**
4. Ouvre le fichier `supabase_schema.sql` (à la racine du projet)
5. Colle tout le contenu et clique **Run**

Cela crée toutes les tables, les politiques de sécurité (RLS), et insère les données de test.

---

## 👤 Étape 2 — Créer les utilisateurs de test

Dans Supabase → **Authentication** → **Users** → **Add user** :

| Email | Mot de passe | Rôle |
|-------|-------------|------|
| admin@edh.ht | Admin1234! | admin |
| technicien@edh.ht | Tech1234! | technicien |
| chef@edh.ht | Chef1234! | chef-technicien |
| agent@edh.ht | Agent1234! | agent |
| client@edh.ht | Client1234! | client |

> Après création, va dans **Table Editor** → **profiles** et vérifie que le trigger a bien créé les profils. Si non, insère manuellement avec le bon `role`.

---

## 💻 Étape 3 — Lancer en local

```bash
npm install
cp .env.example .env.local
# Remplis .env.local avec tes clés Supabase
npm run dev
```

---

## 🚀 Étape 4 — Déployer sur Vercel

### Option A — Interface Vercel (recommandé)

1. Va sur [vercel.com](https://vercel.com) et connecte ton compte GitHub
2. Importe ce repo
3. Dans **Environment Variables**, ajoute :
   - `VITE_SUPABASE_URL` = `https://esczldylqegftynjzywd.supabase.co`
   - `VITE_SUPABASE_ANON_KEY` = ta clé anon
4. Clique **Deploy**

### Option B — CLI Vercel

```bash
npm i -g vercel
vercel login
vercel --prod
```

Lors du déploiement, Vercel te demandera les variables d'environnement.

---

## 📁 Structure des fichiers ajoutés

```
src/lib/
  supabase.ts     → Client Supabase + types TypeScript
  auth.tsx        → Contexte d'authentification (AuthProvider, useAuth)
  hooks.ts        → Hooks React pour chaque table (usePannes, useClients, etc.)

supabase_schema.sql  → Script SQL complet à exécuter dans Supabase
vercel.json          → Configuration de déploiement Vercel
.env.local           → Variables d'environnement (ne pas committer)
.env.example         → Template pour les variables d'environnement
```

---

## 🔌 Utiliser les hooks dans tes composants

```tsx
import { usePannes } from '../../lib/hooks';

export function GestionPannes() {
  const { pannes, loading, addPanne, updatePanne } = usePannes();

  if (loading) return <div>Chargement...</div>;

  return (
    <div>
      {pannes.map(panne => (
        <div key={panne.id}>{panne.description}</div>
      ))}
    </div>
  );
}
```

```tsx
import { useAuth } from '../../lib/auth';

export function MonComposant() {
  const { profile, signOut } = useAuth();
  return <div>Connecté en tant que {profile?.role}</div>;
}
```

---

## 🔐 Rôles et permissions

| Rôle | Clients | Pannes | Interventions | Factures |
|------|---------|--------|---------------|----------|
| admin | ✅ tout | ✅ tout | ✅ tout | ✅ tout |
| chef-technicien | 👁 voir | ✅ tout | ✅ tout | — |
| technicien | — | 👁 voir | ✅ ses interventions | — |
| agent | ✅ tout | ✅ tout | — | ✅ tout |
| client | 👁 son compte | 👁 ses pannes | — | 👁 ses factures |
