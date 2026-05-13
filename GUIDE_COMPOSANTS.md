# 📚 GUIDE DES COMPOSANTS & EXEMPLES DE CODE

## 🎨 Composants UI Disponibles (shadcn/ui)

Tous les composants UI sont déjà installés et disponibles dans `/src/app/components/ui/`

---

## 🔷 CARTES (Cards)

### Carte simple
```tsx
import { Card, CardHeader, CardTitle, CardContent } from "@/components/ui/card";

<Card>
  <CardHeader>
    <CardTitle>Titre de la carte</CardTitle>
  </CardHeader>
  <CardContent>
    <p>Contenu de la carte</p>
  </CardContent>
</Card>
```

### Carte statistique
```tsx
<Card className="card-hover">
  <CardContent className="p-6">
    <div className="flex items-center justify-between">
      <div>
        <p className="text-sm text-gray-500">Total Pannes</p>
        <h3 className="text-3xl font-bold" style={{ color: "var(--edh-orange)" }}>
          45
        </h3>
        <p className="text-xs text-green-500">+12% ce mois</p>
      </div>
      <div className="w-12 h-12 rounded-full flex items-center justify-center"
           style={{ backgroundColor: "rgba(245, 166, 35, 0.1)" }}>
        <AlertCircle size={24} style={{ color: "var(--edh-orange)" }} />
      </div>
    </div>
  </CardContent>
</Card>
```

---

## 🔷 BOUTONS (Buttons)

### Boutons de base
```tsx
import { Button } from "@/components/ui/button";
import { Plus, Pencil, Trash2 } from "lucide-react";

{/* Bouton principal orange EDH */}
<Button className="btn-edh-primary">
  <Plus className="mr-2" size={16} />
  Ajouter
</Button>

{/* Bouton secondaire */}
<Button variant="outline">
  Annuler
</Button>

{/* Bouton avec icône seulement */}
<Button variant="ghost" size="icon">
  <Pencil size={16} />
</Button>

{/* Bouton danger */}
<Button variant="destructive">
  <Trash2 className="mr-2" size={16} />
  Supprimer
</Button>
```

---

## 🔷 FORMULAIRES

### Input simple
```tsx
import { Input } from "@/components/ui/input";
import { Label } from "@/components/ui/label";

<div className="space-y-2">
  <Label htmlFor="email">Email</Label>
  <Input 
    id="email"
    type="email"
    placeholder="exemple@edh.ht"
    value={email}
    onChange={(e) => setEmail(e.target.value)}
  />
</div>
```

### Textarea
```tsx
import { Textarea } from "@/components/ui/textarea";

<div className="space-y-2">
  <Label htmlFor="description">Description</Label>
  <Textarea 
    id="description"
    placeholder="Décrivez le problème..."
    rows={4}
    value={description}
    onChange={(e) => setDescription(e.target.value)}
  />
</div>
```

### Select (Liste déroulante)
```tsx
import { Select, SelectContent, SelectItem, SelectTrigger, SelectValue } from "@/components/ui/select";

<div className="space-y-2">
  <Label>Zone</Label>
  <Select value={zone} onValueChange={setZone}>
    <SelectTrigger>
      <SelectValue placeholder="Choisir une zone" />
    </SelectTrigger>
    <SelectContent>
      <SelectItem value="port-au-prince">Port-au-Prince</SelectItem>
      <SelectItem value="petion-ville">Pétion-Ville</SelectItem>
      <SelectItem value="delmas">Delmas</SelectItem>
      <SelectItem value="carrefour">Carrefour</SelectItem>
      <SelectItem value="tabarre">Tabarre</SelectItem>
    </SelectContent>
  </Select>
</div>
```

### Radio Group
```tsx
import { RadioGroup, RadioGroupItem } from "@/components/ui/radio-group";

<RadioGroup value={priorite} onValueChange={setPriorite}>
  <div className="flex items-center space-x-2">
    <RadioGroupItem value="basse" id="basse" />
    <Label htmlFor="basse">Basse</Label>
  </div>
  <div className="flex items-center space-x-2">
    <RadioGroupItem value="normale" id="normale" />
    <Label htmlFor="normale">Normale</Label>
  </div>
  <div className="flex items-center space-x-2">
    <RadioGroupItem value="urgente" id="urgente" />
    <Label htmlFor="urgente">Urgente</Label>
  </div>
</RadioGroup>
```

### Checkbox
```tsx
import { Checkbox } from "@/components/ui/checkbox";

<div className="flex items-center space-x-2">
  <Checkbox 
    id="accept"
    checked={accepted}
    onCheckedChange={setAccepted}
  />
  <Label htmlFor="accept">J'accepte les conditions</Label>
</div>
```

---

## 🔷 TABLEAUX (Tables)

### Tableau complet
```tsx
import { 
  Table, 
  TableBody, 
  TableCell, 
  TableHead, 
  TableHeader, 
  TableRow 
} from "@/components/ui/table";
import { StatusBadge } from "@/components/StatusBadge";
import { Button } from "@/components/ui/button";
import { Pencil, Trash2, Eye } from "lucide-react";

<div className="border rounded-lg overflow-hidden">
  <Table>
    <TableHeader>
      <TableRow>
        <TableHead>ID</TableHead>
        <TableHead>Client</TableHead>
        <TableHead>Description</TableHead>
        <TableHead>Zone</TableHead>
        <TableHead>Statut</TableHead>
        <TableHead>Date</TableHead>
        <TableHead className="text-right">Actions</TableHead>
      </TableRow>
    </TableHeader>
    <TableBody>
      {pannes.map(panne => (
        <TableRow key={panne.id} className="table-row-hover">
          <TableCell className="font-medium">{panne.id}</TableCell>
          <TableCell>{panne.clientNom}</TableCell>
          <TableCell className="max-w-xs truncate">{panne.description}</TableCell>
          <TableCell>{panne.zone}</TableCell>
          <TableCell>
            <StatusBadge status={panne.status} />
            {panne.priorite === "urgente" && (
              <Badge className="ml-2 badge-urgent">Urgent</Badge>
            )}
          </TableCell>
          <TableCell>{new Date(panne.dateCreation).toLocaleDateString('fr-FR')}</TableCell>
          <TableCell className="text-right space-x-2">
            <Button variant="ghost" size="icon" onClick={() => handleView(panne)}>
              <Eye size={16} />
            </Button>
            <Button variant="ghost" size="icon" onClick={() => handleEdit(panne)}>
              <Pencil size={16} />
            </Button>
            <Button variant="ghost" size="icon" onClick={() => handleDelete(panne.id)}>
              <Trash2 size={16} className="text-red-500" />
            </Button>
          </TableCell>
        </TableRow>
      ))}
    </TableBody>
  </Table>
</div>

{/* Message si tableau vide */}
{pannes.length === 0 && (
  <div className="empty-state">
    <AlertCircle className="empty-state-icon" />
    <p>Aucune panne trouvée</p>
  </div>
)}
```

---

## 🔷 MODALES (Dialogs)

### Dialog simple
```tsx
import { 
  Dialog, 
  DialogContent, 
  DialogHeader, 
  DialogTitle, 
  DialogTrigger,
  DialogFooter 
} from "@/components/ui/dialog";

<Dialog open={dialogOpen} onOpenChange={setDialogOpen}>
  <DialogTrigger asChild>
    <Button className="btn-edh-primary">
      <Plus className="mr-2" size={16} />
      Ajouter une panne
    </Button>
  </DialogTrigger>
  
  <DialogContent className="max-w-2xl">
    <DialogHeader>
      <DialogTitle>Créer une nouvelle panne</DialogTitle>
    </DialogHeader>
    
    <div className="space-y-4 py-4">
      {/* Formulaire ici */}
      <div className="space-y-2">
        <Label>Client</Label>
        <Select value={clientId} onValueChange={setClientId}>
          <SelectTrigger>
            <SelectValue />
          </SelectTrigger>
          <SelectContent>
            {mockClients.map(client => (
              <SelectItem key={client.id} value={client.id}>
                {client.prenom} {client.nom} ({client.numeroCompte})
              </SelectItem>
            ))}
          </SelectContent>
        </Select>
      </div>
      
      <div className="space-y-2">
        <Label>Description</Label>
        <Textarea 
          placeholder="Décrivez le problème..."
          rows={4}
        />
      </div>
    </div>
    
    <DialogFooter>
      <Button variant="outline" onClick={() => setDialogOpen(false)}>
        Annuler
      </Button>
      <Button className="btn-edh-primary" onClick={handleSave}>
        Enregistrer
      </Button>
    </DialogFooter>
  </DialogContent>
</Dialog>
```

### Dialog de confirmation
```tsx
import { 
  AlertDialog,
  AlertDialogAction,
  AlertDialogCancel,
  AlertDialogContent,
  AlertDialogDescription,
  AlertDialogFooter,
  AlertDialogHeader,
  AlertDialogTitle,
} from "@/components/ui/alert-dialog";

const [confirmOpen, setConfirmOpen] = useState(false);
const [itemToDelete, setItemToDelete] = useState<string | null>(null);

const handleDeleteClick = (id: string) => {
  setItemToDelete(id);
  setConfirmOpen(true);
};

const handleConfirmDelete = () => {
  if (itemToDelete) {
    // Supprimer l'élément
    setPannes(pannes.filter(p => p.id !== itemToDelete));
    setConfirmOpen(false);
  }
};

<AlertDialog open={confirmOpen} onOpenChange={setConfirmOpen}>
  <AlertDialogContent>
    <AlertDialogHeader>
      <AlertDialogTitle>Êtes-vous sûr ?</AlertDialogTitle>
      <AlertDialogDescription>
        Cette action est irréversible. La panne sera définitivement supprimée.
      </AlertDialogDescription>
    </AlertDialogHeader>
    <AlertDialogFooter>
      <AlertDialogCancel>Annuler</AlertDialogCancel>
      <AlertDialogAction onClick={handleConfirmDelete}>
        Supprimer
      </AlertDialogAction>
    </AlertDialogFooter>
  </AlertDialogContent>
</AlertDialog>
```

---

## 🔷 ONGLETS (Tabs)

```tsx
import { Tabs, TabsContent, TabsList, TabsTrigger } from "@/components/ui/tabs";

<Tabs defaultValue="infos" className="w-full">
  <TabsList className="grid w-full grid-cols-3">
    <TabsTrigger value="infos">Informations</TabsTrigger>
    <TabsTrigger value="pannes">Pannes</TabsTrigger>
    <TabsTrigger value="factures">Factures</TabsTrigger>
  </TabsList>
  
  <TabsContent value="infos">
    <Card>
      <CardHeader>
        <CardTitle>Informations personnelles</CardTitle>
      </CardHeader>
      <CardContent>
        {/* Contenu onglet infos */}
      </CardContent>
    </Card>
  </TabsContent>
  
  <TabsContent value="pannes">
    <Card>
      <CardHeader>
        <CardTitle>Historique des pannes</CardTitle>
      </CardHeader>
      <CardContent>
        {/* Contenu onglet pannes */}
      </CardContent>
    </Card>
  </TabsContent>
  
  <TabsContent value="factures">
    <Card>
      <CardHeader>
        <CardTitle>Historique des factures</CardTitle>
      </CardHeader>
      <CardContent>
        {/* Contenu onglet factures */}
      </CardContent>
    </Card>
  </TabsContent>
</Tabs>
```

---

## 🔷 BADGES

```tsx
import { Badge } from "@/components/ui/badge";

{/* Badges avec classes custom */}
<Badge className="badge-en-attente">En attente</Badge>
<Badge className="badge-en-cours">En cours</Badge>
<Badge className="badge-termine">Terminé</Badge>
<Badge className="badge-urgent">Urgent</Badge>

{/* Badge avec compteur */}
<div className="relative inline-block">
  <Bell size={20} />
  <span className="notification-badge">5</span>
</div>
```

---

## 🔷 GRAPHIQUES (Recharts)

### Line Chart (Ligne)
```tsx
import { LineChart, Line, XAxis, YAxis, CartesianGrid, Tooltip, Legend } from "recharts";

const data = [
  { mois: "Jan", pannes: 12, interventions: 10 },
  { mois: "Fév", pannes: 15, interventions: 14 },
  { mois: "Mar", pannes: 10, interventions: 9 },
  { mois: "Avr", pannes: 18, interventions: 16 },
  { mois: "Mai", pannes: 14, interventions: 13 },
  { mois: "Juin", pannes: 20, interventions: 19 },
];

<Card>
  <CardHeader>
    <CardTitle>Évolution des pannes</CardTitle>
  </CardHeader>
  <CardContent>
    <LineChart width={600} height={300} data={data}>
      <CartesianGrid strokeDasharray="3 3" />
      <XAxis dataKey="mois" />
      <YAxis />
      <Tooltip />
      <Legend />
      <Line 
        type="monotone" 
        dataKey="pannes" 
        stroke="var(--edh-orange)" 
        strokeWidth={2}
      />
      <Line 
        type="monotone" 
        dataKey="interventions" 
        stroke="var(--edh-blue)" 
        strokeWidth={2}
      />
    </LineChart>
  </CardContent>
</Card>
```

### Bar Chart (Barres)
```tsx
import { BarChart, Bar, XAxis, YAxis, CartesianGrid, Tooltip, Legend } from "recharts";

const data = [
  { technicien: "Marie P.", termine: 15, enCours: 3 },
  { technicien: "Paul J.", termine: 12, enCours: 5 },
  { technicien: "Luc B.", termine: 18, enCours: 2 },
];

<BarChart width={500} height={300} data={data}>
  <CartesianGrid strokeDasharray="3 3" />
  <XAxis dataKey="technicien" />
  <YAxis />
  <Tooltip />
  <Legend />
  <Bar dataKey="termine" fill="var(--edh-green)" />
  <Bar dataKey="enCours" fill="var(--edh-blue)" />
</BarChart>
```

### Pie Chart (Camembert)
```tsx
import { PieChart, Pie, Cell, Tooltip, Legend } from "recharts";

const data = [
  { name: "Port-au-Prince", value: 15 },
  { name: "Pétion-Ville", value: 8 },
  { name: "Delmas", value: 12 },
  { name: "Carrefour", value: 5 },
];

const COLORS = ["var(--edh-orange)", "var(--edh-blue)", "var(--edh-green)", "#9333EA"];

<PieChart width={400} height={300}>
  <Pie
    data={data}
    cx={200}
    cy={150}
    labelLine={false}
    label={(entry) => entry.name}
    outerRadius={80}
    fill="#8884d8"
    dataKey="value"
  >
    {data.map((entry, index) => (
      <Cell key={`cell-${index}`} fill={COLORS[index % COLORS.length]} />
    ))}
  </Pie>
  <Tooltip />
  <Legend />
</PieChart>
```

---

## 🔷 NOTIFICATIONS (Toast)

```tsx
import { toast } from "sonner";

// Succès
const handleSave = () => {
  // ... logique de sauvegarde
  toast.success("Panne créée avec succès !");
};

// Erreur
const handleError = () => {
  toast.error("Une erreur s'est produite");
};

// Info
toast.info("Nouvelle notification");

// Avec action
toast("Panne créée", {
  action: {
    label: "Voir",
    onClick: () => navigate("/admin/pannes"),
  },
});
```

---

## 🔷 RECHERCHE & FILTRES

### Barre de recherche avec icône
```tsx
import { Search } from "lucide-react";

<div className="relative max-w-md">
  <Search 
    className="absolute left-3 top-1/2 -translate-y-1/2 text-gray-400" 
    size={20} 
  />
  <Input 
    placeholder="Rechercher..." 
    className="pl-10"
    value={searchTerm}
    onChange={(e) => setSearchTerm(e.target.value)}
  />
</div>
```

### Filtres multiples
```tsx
<div className="flex gap-4 items-center">
  <div className="flex-1 max-w-md">
    <Input 
      placeholder="Rechercher par nom, ID..." 
      value={searchTerm}
      onChange={(e) => setSearchTerm(e.target.value)}
    />
  </div>
  
  <Select value={filterStatus} onValueChange={setFilterStatus}>
    <SelectTrigger className="w-48">
      <SelectValue placeholder="Statut" />
    </SelectTrigger>
    <SelectContent>
      <SelectItem value="tous">Tous</SelectItem>
      <SelectItem value="en-attente">En attente</SelectItem>
      <SelectItem value="en-cours">En cours</SelectItem>
      <SelectItem value="termine">Terminé</SelectItem>
    </SelectContent>
  </Select>
  
  <Select value={filterZone} onValueChange={setFilterZone}>
    <SelectTrigger className="w-48">
      <SelectValue placeholder="Zone" />
    </SelectTrigger>
    <SelectContent>
      <SelectItem value="tous">Toutes</SelectItem>
      <SelectItem value="port-au-prince">Port-au-Prince</SelectItem>
      <SelectItem value="petion-ville">Pétion-Ville</SelectItem>
    </SelectContent>
  </Select>
</div>
```

### Logique de filtrage
```tsx
const [searchTerm, setSearchTerm] = useState("");
const [filterStatus, setFilterStatus] = useState("tous");
const [filterZone, setFilterZone] = useState("tous");

const filteredPannes = pannes.filter(panne => {
  // Recherche
  const matchSearch = 
    panne.clientNom.toLowerCase().includes(searchTerm.toLowerCase()) ||
    panne.id.toLowerCase().includes(searchTerm.toLowerCase()) ||
    panne.description.toLowerCase().includes(searchTerm.toLowerCase());
  
  // Filtre statut
  const matchStatus = filterStatus === "tous" || panne.status === filterStatus;
  
  // Filtre zone
  const matchZone = filterZone === "tous" || panne.zone === filterZone;
  
  return matchSearch && matchStatus && matchZone;
});
```

---

## 🔷 DATES & HEURES

### Formater les dates
```tsx
import { format } from "date-fns";
import { fr } from "date-fns/locale";

// Date courte
{format(new Date(panne.dateCreation), "dd/MM/yyyy")}

// Date longue
{format(new Date(panne.dateCreation), "d MMMM yyyy", { locale: fr })}

// Date + heure
{format(new Date(panne.dateCreation), "dd/MM/yyyy 'à' HH:mm")}

// Temps relatif (approximatif)
const getRelativeTime = (date: string) => {
  const now = new Date();
  const past = new Date(date);
  const diffMs = now.getTime() - past.getTime();
  const diffMins = Math.floor(diffMs / 60000);
  
  if (diffMins < 1) return "À l'instant";
  if (diffMins < 60) return `il y a ${diffMins} min`;
  
  const diffHours = Math.floor(diffMins / 60);
  if (diffHours < 24) return `il y a ${diffHours}h`;
  
  const diffDays = Math.floor(diffHours / 24);
  return `il y a ${diffDays}j`;
};
```

---

## 🔷 GRILLE RESPONSIVE

```tsx
{/* 1 colonne mobile, 2 tablette, 4 desktop */}
<div className="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-4 gap-4">
  <Card>{/* Carte 1 */}</Card>
  <Card>{/* Carte 2 */}</Card>
  <Card>{/* Carte 3 */}</Card>
  <Card>{/* Carte 4 */}</Card>
</div>

{/* 2 colonnes égales */}
<div className="grid grid-cols-1 lg:grid-cols-2 gap-6">
  <div>{/* Colonne gauche */}</div>
  <div>{/* Colonne droite */}</div>
</div>
```

---

## 🔷 LOADING & ÉTATS VIDES

### Spinner de chargement
```tsx
const [loading, setLoading] = useState(false);

{loading ? (
  <div className="flex justify-center items-center h-64">
    <div className="spinner"></div>
  </div>
) : (
  <div>{/* Contenu */}</div>
)}
```

### État vide
```tsx
{pannes.length === 0 && (
  <div className="empty-state">
    <AlertCircle size={48} className="empty-state-icon" />
    <h3 className="text-lg font-semibold text-gray-700">Aucune panne</h3>
    <p className="text-gray-500">Commencez par créer une nouvelle panne</p>
    <Button className="mt-4 btn-edh-primary">
      <Plus className="mr-2" size={16} />
      Créer une panne
    </Button>
  </div>
)}
```

---

## 🔷 ICÔNES (Lucide React)

### Icônes courantes
```tsx
import {
  Home,           // Accueil
  Users,          // Utilisateurs
  AlertCircle,    // Pannes
  Wrench,         // Interventions
  Calendar,       // Planning
  FileText,       // Factures
  Bell,           // Notifications
  Search,         // Recherche
  Plus,           // Ajouter
  Pencil,         // Modifier
  Trash2,         // Supprimer
  Eye,            // Voir
  Check,          // Valider
  X,              // Fermer
  Menu,           // Menu hamburger
  LogOut,         // Déconnexion
  ChevronLeft,    // Flèche gauche
  ChevronRight,   // Flèche droite
  Download,       // Télécharger
  Upload,         // Uploader
  Filter,         // Filtrer
  Settings,       // Paramètres
} from "lucide-react";

{/* Utilisation */}
<AlertCircle size={20} color="var(--edh-orange)" />
```

---

## 🔷 COMPOSANT STATUSBADGE

```tsx
// Déjà créé, à utiliser ainsi :
import { StatusBadge } from "@/components/StatusBadge";

<StatusBadge status="en-attente" />
<StatusBadge status="en-cours" />
<StatusBadge status="termine" />
<StatusBadge status="urgent" />
```

---

## 🎯 CONSEILS PRATIQUES

### 1. Import des données mock
```tsx
import { mockPannes, mockClients, mockUsers } from "@/lib/mockData";
import type { Panne, Client, User } from "@/lib/types";
```

### 2. State management
```tsx
const [data, setData] = useState<Panne[]>(mockPannes);
const [loading, setLoading] = useState(false);
const [dialogOpen, setDialogOpen] = useState(false);
const [selectedItem, setSelectedItem] = useState<Panne | null>(null);
```

### 3. Handlers CRUD
```tsx
const handleCreate = () => {
  setSelectedItem(null);
  setDialogOpen(true);
};

const handleEdit = (item: Panne) => {
  setSelectedItem(item);
  setDialogOpen(true);
};

const handleDelete = (id: string) => {
  if (confirm("Supprimer cet élément ?")) {
    setData(data.filter(item => item.id !== id));
    toast.success("Élément supprimé");
  }
};

const handleSave = (item: Panne) => {
  if (selectedItem) {
    // Modifier
    setData(data.map(d => d.id === item.id ? item : d));
    toast.success("Élément modifié");
  } else {
    // Créer
    const newItem = { ...item, id: `P${Date.now()}` };
    setData([...data, newItem]);
    toast.success("Élément créé");
  }
  setDialogOpen(false);
};
```

### 4. Navigation
```tsx
import { useNavigate, useLocation } from "react-router";

const navigate = useNavigate();
const location = useLocation();

// Rediriger
navigate("/admin/pannes");

// Vérifier route active
const isActive = location.pathname === "/admin/pannes";
```

---

**Ce guide contient tous les exemples de code dont vous avez besoin ! 🚀**
