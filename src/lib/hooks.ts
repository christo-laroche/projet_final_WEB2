import { useEffect, useState, useCallback } from 'react';
import { supabase, Client, Panne, Intervention, Facture, Notification, Profile } from './supabase';

// =====================================================
// HOOK: useClients
// =====================================================
export function useClients() {
  const [clients, setClients] = useState<Client[]>([]);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState<string | null>(null);

  const fetch = useCallback(async () => {
    setLoading(true);
    const { data, error } = await supabase.from('clients').select('*').order('created_at', { ascending: false });
    if (error) setError(error.message);
    else setClients(data as Client[]);
    setLoading(false);
  }, []);

  useEffect(() => { fetch(); }, [fetch]);

  const addClient = async (client: Omit<Client, 'id' | 'created_at'>) => {
    const { data, error } = await supabase.from('clients').insert(client).select().single();
    if (error) return { error: error.message };
    setClients(prev => [data as Client, ...prev]);
    return { error: null };
  };

  const updateClient = async (id: string, updates: Partial<Client>) => {
    const { error } = await supabase.from('clients').update(updates).eq('id', id);
    if (error) return { error: error.message };
    setClients(prev => prev.map(c => c.id === id ? { ...c, ...updates } : c));
    return { error: null };
  };

  const deleteClient = async (id: string) => {
    const { error } = await supabase.from('clients').delete().eq('id', id);
    if (error) return { error: error.message };
    setClients(prev => prev.filter(c => c.id !== id));
    return { error: null };
  };

  return { clients, loading, error, refetch: fetch, addClient, updateClient, deleteClient };
}

// =====================================================
// HOOK: usePannes
// =====================================================
export function usePannes() {
  const [pannes, setPannes] = useState<Panne[]>([]);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState<string | null>(null);

  const fetch = useCallback(async () => {
    setLoading(true);
    const { data, error } = await supabase.from('pannes').select('*').order('created_at', { ascending: false });
    if (error) setError(error.message);
    else setPannes(data as Panne[]);
    setLoading(false);
  }, []);

  useEffect(() => { fetch(); }, [fetch]);

  const addPanne = async (panne: Omit<Panne, 'id' | 'created_at'>) => {
    const { data, error } = await supabase.from('pannes').insert(panne).select().single();
    if (error) return { error: error.message };
    setPannes(prev => [data as Panne, ...prev]);
    return { error: null };
  };

  const updatePanne = async (id: string, updates: Partial<Panne>) => {
    const { error } = await supabase.from('pannes').update(updates).eq('id', id);
    if (error) return { error: error.message };
    setPannes(prev => prev.map(p => p.id === id ? { ...p, ...updates } : p));
    return { error: null };
  };

  const assignerTechnicien = async (panneId: string, technicienId: string, technicienNom: string) => {
    return updatePanne(panneId, {
      technicien_assigne_id: technicienId,
      technicien_nom: technicienNom,
      status: 'assigne',
      date_assignation: new Date().toISOString(),
    });
  };

  return { pannes, loading, error, refetch: fetch, addPanne, updatePanne, assignerTechnicien };
}

// =====================================================
// HOOK: useInterventions
// =====================================================
export function useInterventions(technicienId?: string) {
  const [interventions, setInterventions] = useState<Intervention[]>([]);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState<string | null>(null);

  const fetch = useCallback(async () => {
    setLoading(true);
    let query = supabase.from('interventions').select('*').order('date_debut', { ascending: false });
    if (technicienId) query = query.eq('technicien_id', technicienId);
    const { data, error } = await query;
    if (error) setError(error.message);
    else setInterventions(data as Intervention[]);
    setLoading(false);
  }, [technicienId]);

  useEffect(() => { fetch(); }, [fetch]);

  const addIntervention = async (intervention: Omit<Intervention, 'id' | 'created_at'>) => {
    const { data, error } = await supabase.from('interventions').insert(intervention).select().single();
    if (error) return { error: error.message };
    setInterventions(prev => [data as Intervention, ...prev]);
    return { error: null };
  };

  const updateIntervention = async (id: string, updates: Partial<Intervention>) => {
    const { error } = await supabase.from('interventions').update(updates).eq('id', id);
    if (error) return { error: error.message };
    setInterventions(prev => prev.map(i => i.id === id ? { ...i, ...updates } : i));
    return { error: null };
  };

  const terminerIntervention = async (id: string, notes?: string) => {
    const dateFin = new Date().toISOString();
    const intervention = interventions.find(i => i.id === id);
    const duree = intervention
      ? Math.round((new Date(dateFin).getTime() - new Date(intervention.date_debut).getTime()) / 60000)
      : undefined;
    return updateIntervention(id, { status: 'terminee', date_fin: dateFin, duree, notes });
  };

  return { interventions, loading, error, refetch: fetch, addIntervention, updateIntervention, terminerIntervention };
}

// =====================================================
// HOOK: useFactures
// =====================================================
export function useFactures(clientId?: string) {
  const [factures, setFactures] = useState<Facture[]>([]);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState<string | null>(null);

  const fetch = useCallback(async () => {
    setLoading(true);
    let query = supabase.from('factures').select('*').order('created_at', { ascending: false });
    if (clientId) query = query.eq('client_id', clientId);
    const { data, error } = await query;
    if (error) setError(error.message);
    else setFactures(data as Facture[]);
    setLoading(false);
  }, [clientId]);

  useEffect(() => { fetch(); }, [fetch]);

  const addFacture = async (facture: Omit<Facture, 'id' | 'created_at'>) => {
    const { data, error } = await supabase.from('factures').insert(facture).select().single();
    if (error) return { error: error.message };
    setFactures(prev => [data as Facture, ...prev]);
    return { error: null };
  };

  const updateFacture = async (id: string, updates: Partial<Facture>) => {
    const { error } = await supabase.from('factures').update(updates).eq('id', id);
    if (error) return { error: error.message };
    setFactures(prev => prev.map(f => f.id === id ? { ...f, ...updates } : f));
    return { error: null };
  };

  const marquerPayee = async (id: string, mode: Facture['mode_paiement']) => {
    return updateFacture(id, {
      statut: 'payee',
      date_paiement: new Date().toISOString().split('T')[0],
      mode_paiement: mode,
    });
  };

  return { factures, loading, error, refetch: fetch, addFacture, updateFacture, marquerPayee };
}

// =====================================================
// HOOK: useNotifications
// =====================================================
export function useNotifications(userId: string) {
  const [notifications, setNotifications] = useState<Notification[]>([]);
  const [loading, setLoading] = useState(true);

  const fetch = useCallback(async () => {
    if (!userId) return;
    setLoading(true);
    const { data } = await supabase
      .from('notifications')
      .select('*')
      .eq('user_id', userId)
      .order('created_at', { ascending: false });
    setNotifications(data as Notification[] || []);
    setLoading(false);
  }, [userId]);

  useEffect(() => { fetch(); }, [fetch]);

  const marquerLue = async (id: string) => {
    await supabase.from('notifications').update({ lue: true }).eq('id', id);
    setNotifications(prev => prev.map(n => n.id === id ? { ...n, lue: true } : n));
  };

  const marquerToutesLues = async () => {
    await supabase.from('notifications').update({ lue: true }).eq('user_id', userId);
    setNotifications(prev => prev.map(n => ({ ...n, lue: true })));
  };

  const nonLues = notifications.filter(n => !n.lue).length;

  return { notifications, loading, nonLues, marquerLue, marquerToutesLues, refetch: fetch };
}

// =====================================================
// HOOK: useProfiles (admin seulement)
// =====================================================
export function useProfiles() {
  const [profiles, setProfiles] = useState<Profile[]>([]);
  const [loading, setLoading] = useState(true);

  useEffect(() => {
    supabase.from('profiles').select('*').order('created_at', { ascending: false })
      .then(({ data }) => {
        setProfiles(data as Profile[] || []);
        setLoading(false);
      });
  }, []);

  const updateProfile = async (id: string, updates: Partial<Profile>) => {
    const { error } = await supabase.from('profiles').update(updates).eq('id', id);
    if (error) return { error: error.message };
    setProfiles(prev => prev.map(p => p.id === id ? { ...p, ...updates } : p));
    return { error: null };
  };

  return { profiles, loading, updateProfile };
}
