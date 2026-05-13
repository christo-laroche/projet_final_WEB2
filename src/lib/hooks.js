import { useEffect, useState, useCallback } from 'react';
import { supabase } from './supabase';

export function useClients() {
  const [clients, setClients] = useState([]);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState(null);

  const fetch = useCallback(async () => {
    setLoading(true);
    const { data, error } = await supabase.from('clients').select('*').order('created_at', { ascending: false });
    if (error) setError(error.message);
    else setClients(data || []);
    setLoading(false);
  }, []);

  useEffect(() => { fetch(); }, [fetch]);

  const addClient = async (client) => {
    const { data, error } = await supabase.from('clients').insert(client).select().single();
    if (error) return { error: error.message };
    setClients(prev => [data, ...prev]);
    return { error: null };
  };

  const updateClient = async (id, updates) => {
    const { error } = await supabase.from('clients').update(updates).eq('id', id);
    if (error) return { error: error.message };
    setClients(prev => prev.map(c => c.id === id ? { ...c, ...updates } : c));
    return { error: null };
  };

  const deleteClient = async (id) => {
    const { error } = await supabase.from('clients').delete().eq('id', id);
    if (error) return { error: error.message };
    setClients(prev => prev.filter(c => c.id !== id));
    return { error: null };
  };

  return { clients, loading, error, refetch: fetch, addClient, updateClient, deleteClient };
}

export function usePannes() {
  const [pannes, setPannes] = useState([]);
  const [loading, setLoading] = useState(true);

  const fetch = useCallback(async () => {
    setLoading(true);
    const { data, error } = await supabase.from('pannes').select('*').order('created_at', { ascending: false });
    if (error) setError(error.message);
    else setPannes(data || []);
    setLoading(false);
  }, []);

  useEffect(() => { fetch(); }, [fetch]);

  const addPanne = async (panne) => {
    const { data, error } = await supabase.from('pannes').insert(panne).select().single();
    if (error) return { error: error.message };
    setPannes(prev => [data, ...prev]);
    return { error: null };
  };

  const updatePanne = async (id, updates) => {
    const { error } = await supabase.from('pannes').update(updates).eq('id', id);
    if (error) return { error: error.message };
    setPannes(prev => prev.map(p => p.id === id ? { ...p, ...updates } : p));
    return { error: null };
  };

  const assignerTechnicien = async (panneId, technicienId, technicienNom) => {
    const { error } = await supabase.from('pannes').update({ technicien_assigne_id: technicienId, technicien_nom: technicienNom, status: 'assigne' }).eq('id', panneId);
    if (error) return { error: error.message };
    return { error: null };
  };

  return { pannes, loading, refetch: fetch, addPanne, updatePanne, assignerTechnicien };
}
