-- =====================================================
-- EDH - Schéma complet Supabase
-- Coller dans : Supabase Dashboard > SQL Editor > New query
-- =====================================================

-- Extensions
create extension if not exists "uuid-ossp";

-- =====================================================
-- TABLE: profiles (liée à auth.users de Supabase)
-- =====================================================
create table public.profiles (
  id uuid references auth.users(id) on delete cascade primary key,
  email text not null,
  nom text not null,
  prenom text not null,
  role text not null check (role in ('admin', 'technicien', 'chef-technicien', 'agent', 'client')),
  telephone text,
  statut text not null default 'actif' check (statut in ('actif', 'inactif')),
  photo_url text,
  created_at timestamptz default now()
);

-- =====================================================
-- TABLE: clients
-- =====================================================
create table public.clients (
  id uuid default uuid_generate_v4() primary key,
  numero_compte text unique not null,
  nom text not null,
  prenom text,
  email text,
  telephone text,
  adresse text,
  zone text,
  type_client text not null default 'residentiel' check (type_client in ('residentiel', 'commercial')),
  statut_compte text not null default 'actif' check (statut_compte in ('actif', 'suspendu', 'inactif')),
  solde_compte numeric(12,2) default 0,
  created_at timestamptz default now()
);

-- =====================================================
-- TABLE: pannes
-- =====================================================
create table public.pannes (
  id uuid default uuid_generate_v4() primary key,
  client_id uuid references public.clients(id) on delete set null,
  client_nom text,
  description text not null,
  adresse text,
  zone text,
  status text not null default 'en-attente' check (status in ('en-attente', 'assigne', 'en-cours', 'termine')),
  priorite text not null default 'normale' check (priorite in ('basse', 'normale', 'urgente')),
  technicien_assigne_id uuid references public.profiles(id) on delete set null,
  technicien_nom text,
  photos text[],
  notes text,
  date_assignation timestamptz,
  created_at timestamptz default now()
);

-- =====================================================
-- TABLE: interventions
-- =====================================================
create table public.interventions (
  id uuid default uuid_generate_v4() primary key,
  panne_id uuid references public.pannes(id) on delete cascade,
  technicien_id uuid references public.profiles(id) on delete set null,
  technicien_nom text,
  date_debut timestamptz not null default now(),
  date_fin timestamptz,
  duree integer,
  status text not null default 'planifiee' check (status in ('planifiee', 'en-cours', 'terminee', 'annulee')),
  description_travaux text,
  materiel_utilise text[],
  cout_materiel numeric(12,2),
  notes text,
  photos_avant text[],
  photos_apres text[],
  created_at timestamptz default now()
);

-- =====================================================
-- TABLE: factures
-- =====================================================
create table public.factures (
  id uuid default uuid_generate_v4() primary key,
  numero_facture text unique not null,
  client_id uuid references public.clients(id) on delete set null,
  client_nom text,
  periode text,
  date_emission date,
  date_echeance date,
  consommation_kwh numeric(10,2),
  tarif_kwh numeric(8,4),
  montant_ht numeric(12,2),
  taxes numeric(12,2),
  montant_ttc numeric(12,2),
  statut text not null default 'brouillon' check (statut in ('brouillon', 'envoyee', 'payee', 'en-retard')),
  date_paiement date,
  mode_paiement text check (mode_paiement in ('especes', 'carte', 'virement', 'moncash')),
  notes text,
  created_at timestamptz default now()
);

-- =====================================================
-- TABLE: notifications
-- =====================================================
create table public.notifications (
  id uuid default uuid_generate_v4() primary key,
  user_id uuid references public.profiles(id) on delete cascade,
  type text not null check (type in ('panne', 'intervention', 'facture', 'paiement', 'commentaire')),
  titre text not null,
  message text not null,
  lue boolean default false,
  lien text,
  icone text,
  couleur text,
  created_at timestamptz default now()
);

-- =====================================================
-- ROW LEVEL SECURITY (RLS)
-- =====================================================
alter table public.profiles enable row level security;
alter table public.clients enable row level security;
alter table public.pannes enable row level security;
alter table public.interventions enable row level security;
alter table public.factures enable row level security;
alter table public.notifications enable row level security;

-- Profiles: chaque utilisateur voit son profil, admin voit tout
create policy "profiles_select" on public.profiles for select using (
  auth.uid() = id or
  exists (select 1 from public.profiles p where p.id = auth.uid() and p.role = 'admin')
);
create policy "profiles_update" on public.profiles for update using (auth.uid() = id);

-- Clients: admin et agent peuvent tout faire, client voit son propre compte
create policy "clients_select" on public.clients for select using (
  exists (select 1 from public.profiles p where p.id = auth.uid() and p.role in ('admin','agent','chef-technicien','technicien'))
  or exists (select 1 from public.profiles p where p.id = auth.uid() and p.role = 'client' and p.email = clients.email)
);
create policy "clients_insert" on public.clients for insert with check (
  exists (select 1 from public.profiles p where p.id = auth.uid() and p.role in ('admin','agent'))
);
create policy "clients_update" on public.clients for update using (
  exists (select 1 from public.profiles p where p.id = auth.uid() and p.role in ('admin','agent'))
);

-- Pannes: tous les employés voient, clients voient leurs pannes
create policy "pannes_select" on public.pannes for select using (
  exists (select 1 from public.profiles p where p.id = auth.uid() and p.role in ('admin','agent','chef-technicien','technicien'))
  or client_id::text in (select c.id::text from public.clients c join public.profiles p on p.email = c.email where p.id = auth.uid())
);
create policy "pannes_insert" on public.pannes for insert with check (auth.uid() is not null);
create policy "pannes_update" on public.pannes for update using (
  exists (select 1 from public.profiles p where p.id = auth.uid() and p.role in ('admin','agent','chef-technicien','technicien'))
);

-- Interventions: techniciens voient leurs interventions, admin/chef voient tout
create policy "interventions_select" on public.interventions for select using (
  exists (select 1 from public.profiles p where p.id = auth.uid() and p.role in ('admin','chef-technicien'))
  or technicien_id = auth.uid()
);
create policy "interventions_insert" on public.interventions for insert with check (
  exists (select 1 from public.profiles p where p.id = auth.uid() and p.role in ('admin','chef-technicien','technicien'))
);
create policy "interventions_update" on public.interventions for update using (
  exists (select 1 from public.profiles p where p.id = auth.uid() and p.role in ('admin','chef-technicien'))
  or technicien_id = auth.uid()
);

-- Factures: admin et agent gèrent, client voit ses factures
create policy "factures_select" on public.factures for select using (
  exists (select 1 from public.profiles p where p.id = auth.uid() and p.role in ('admin','agent'))
  or client_id::text in (select c.id::text from public.clients c join public.profiles p on p.email = c.email where p.id = auth.uid())
);
create policy "factures_insert" on public.factures for insert with check (
  exists (select 1 from public.profiles p where p.id = auth.uid() and p.role in ('admin','agent'))
);
create policy "factures_update" on public.factures for update using (
  exists (select 1 from public.profiles p where p.id = auth.uid() and p.role in ('admin','agent'))
);

-- Notifications: chaque user voit ses propres notifications
create policy "notifications_select" on public.notifications for select using (user_id = auth.uid());
create policy "notifications_update" on public.notifications for update using (user_id = auth.uid());

-- =====================================================
-- TRIGGER: créer profil automatiquement après signup
-- =====================================================
create or replace function public.handle_new_user()
returns trigger as $$
begin
  insert into public.profiles (id, email, nom, prenom, role)
  values (
    new.id,
    new.email,
    coalesce(new.raw_user_meta_data->>'nom', 'Nouveau'),
    coalesce(new.raw_user_meta_data->>'prenom', 'Utilisateur'),
    coalesce(new.raw_user_meta_data->>'role', 'agent')
  );
  return new;
end;
$$ language plpgsql security definer;

create trigger on_auth_user_created
  after insert on auth.users
  for each row execute procedure public.handle_new_user();

-- =====================================================
-- DONNÉES DE TEST
-- =====================================================

-- Clients
insert into public.clients (numero_compte, nom, prenom, email, telephone, adresse, zone, type_client, statut_compte, solde_compte) values
('C-2026-001', 'Baptiste', 'Jean', 'jean.baptiste@example.com', '+509 4712 3456', '15 Rue Capois, Cité Militaire', 'Port-au-Prince', 'residentiel', 'actif', 1250.00),
('C-2026-002', 'Charles', 'Marie', 'marie.charles@example.com', '+509 4823 4567', '8 Avenue John Brown, Pétion-Ville', 'Pétion-Ville', 'residentiel', 'actif', 0),
('C-2026-003', 'Supermarché BonPrix', '', 'contact@bonprix.ht', '+509 4934 5678', '22 Rue Geffrard, Delmas 31', 'Delmas', 'commercial', 'actif', 5600.00),
('C-2026-004', 'François', 'Pierre', 'pierre.francois@example.com', '+509 4745 6789', '45 Rue Lamartinière, Bois Verna', 'Port-au-Prince', 'residentiel', 'actif', 850.00),
('C-2026-005', 'Joseph', 'Claudette', 'claudette.joseph@example.com', '+509 4856 7890', '12 Impasse Lavaud, Tabarre', 'Tabarre', 'residentiel', 'suspendu', 3200.00),
('C-2026-006', 'Simon', 'André', 'andre.simon@example.com', '+509 4967 8901', '78 Route de Bourdon', 'Pétion-Ville', 'residentiel', 'actif', 0),
('C-2026-007', 'Hôtel Le Plaza', '', 'contact@leplaza.ht', '+509 4778 9012', '10 Rue Capois', 'Port-au-Prince', 'commercial', 'actif', 12000.00),
('C-2026-008', 'Toussaint', 'Micheline', 'micheline.toussaint@example.com', '+509 4889 0123', '5 Rue Mercier, Carrefour', 'Carrefour', 'residentiel', 'actif', 600.00);

-- Pannes (avec client_nom dénormalisé pour affichage rapide)
insert into public.pannes (client_id, client_nom, description, adresse, zone, status, priorite, notes, created_at) values
((select id from public.clients where numero_compte='C-2026-001'), 'Jean Baptiste', 'Coupure de courant depuis 2 jours dans tout le quartier', '15 Rue Capois, Cité Militaire', 'Port-au-Prince', 'en-attente', 'urgente', 'Client appelle tous les jours', '2026-04-02T08:30:00Z'),
((select id from public.clients where numero_compte='C-2026-002'), 'Marie Charles', 'Compteur défectueux, affichage erroné', '8 Avenue John Brown, Pétion-Ville', 'Pétion-Ville', 'assigne', 'normale', null, '2026-04-01T14:20:00Z'),
((select id from public.clients where numero_compte='C-2026-003'), 'Supermarché BonPrix', 'Panne transformateur, magasin sans électricité', '22 Rue Geffrard, Delmas 31', 'Delmas', 'en-cours', 'urgente', 'Transformateur grillé, remplacement nécessaire', '2026-04-03T10:15:00Z'),
((select id from public.clients where numero_compte='C-2026-004'), 'Pierre François', 'Câble arraché par tempête', '45 Rue Lamartinière, Bois Verna', 'Port-au-Prince', 'termine', 'normale', 'Câble remplacé, situation résolue', '2026-03-28T16:45:00Z'),
((select id from public.clients where numero_compte='C-2026-005'), 'Claudette Joseph', 'Voltage instable, lumières clignotent', '12 Impasse Lavaud, Tabarre', 'Tabarre', 'assigne', 'normale', null, '2026-04-03T11:00:00Z'),
((select id from public.clients where numero_compte='C-2026-006'), 'André Simon', 'Disjoncteur saute régulièrement', '78 Route de Bourdon', 'Pétion-Ville', 'en-attente', 'basse', null, '2026-04-04T09:30:00Z'),
((select id from public.clients where numero_compte='C-2026-007'), 'Hôtel Le Plaza', 'Groupe électrogène ne démarre pas', '10 Rue Capois', 'Port-au-Prince', 'en-cours', 'urgente', 'Priorité absolue', '2026-04-04T07:00:00Z'),
((select id from public.clients where numero_compte='C-2026-008'), 'Micheline Toussaint', 'Pas de courant dans une pièce', '5 Rue Mercier, Carrefour', 'Carrefour', 'termine', 'basse', 'Court-circuit dans tableau électrique, réparé', '2026-03-30T13:20:00Z');

-- Factures
insert into public.factures (numero_facture, client_id, client_nom, periode, date_emission, date_echeance, consommation_kwh, tarif_kwh, montant_ht, taxes, montant_ttc, statut, date_paiement, mode_paiement) values
('F-2026-001', (select id from public.clients where numero_compte='C-2026-001'), 'Jean Baptiste', 'Mars 2026', '2026-04-01', '2026-04-15', 150, 8.5, 1275.00, 127.50, 1402.50, 'envoyee', null, null),
('F-2026-002', (select id from public.clients where numero_compte='C-2026-002'), 'Marie Charles', 'Mars 2026', '2026-04-01', '2026-04-15', 95, 8.5, 807.50, 80.75, 888.25, 'payee', '2026-04-03', 'moncash'),
('F-2026-003', (select id from public.clients where numero_compte='C-2026-003'), 'Supermarché BonPrix', 'Mars 2026', '2026-04-01', '2026-04-15', 850, 9.0, 7650.00, 765.00, 8415.00, 'envoyee', null, null),
('F-2026-004', (select id from public.clients where numero_compte='C-2026-004'), 'Pierre François', 'Mars 2026', '2026-04-01', '2026-04-15', 120, 8.5, 1020.00, 102.00, 1122.00, 'en-retard', null, null),
('F-2026-005', (select id from public.clients where numero_compte='C-2026-005'), 'Claudette Joseph', 'Février 2026', '2026-03-01', '2026-03-15', 180, 8.5, 1530.00, 153.00, 1683.00, 'en-retard', null, null),
('F-2026-006', (select id from public.clients where numero_compte='C-2026-006'), 'André Simon', 'Mars 2026', '2026-04-01', '2026-04-15', 75, 8.5, 637.50, 63.75, 701.25, 'payee', '2026-04-02', 'carte'),
('F-2026-007', (select id from public.clients where numero_compte='C-2026-007'), 'Hôtel Le Plaza', 'Mars 2026', '2026-04-01', '2026-04-20', 1500, 9.5, 14250.00, 1425.00, 15675.00, 'envoyee', null, null),
('F-2026-008', (select id from public.clients where numero_compte='C-2026-008'), 'Micheline Toussaint', 'Mars 2026', '2026-04-01', '2026-04-15', 105, 8.5, 892.50, 89.25, 981.75, 'brouillon', null, null);
