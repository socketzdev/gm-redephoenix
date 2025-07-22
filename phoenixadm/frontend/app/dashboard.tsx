import React, { useEffect, useState } from 'react';
import Sidebar from '../components/Sidebar';
import { motion } from 'framer-motion';

export default function Dashboard() {
  const [playersCount, setPlayersCount] = useState<number | null>(null);
  const [staffCount, setStaffCount] = useState<number | null>(null);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState('');

  useEffect(() => {
    async function fetchData() {
      setLoading(true);
      setError('');
      try {
        const [playersRes, staffRes] = await Promise.all([
          fetch('/api/players.php'),
          fetch('/api/staff.php'),
        ]);
        const playersData = await playersRes.json();
        const staffData = await staffRes.json();
        if (playersData.success && staffData.success) {
          setPlayersCount(playersData.players.length);
          setStaffCount(staffData.staff.length);
        } else {
          setError('Erro ao buscar dados do painel');
        }
      } catch (err) {
        setError('Erro de conexão com o servidor');
      }
      setLoading(false);
    }
    fetchData();
  }, []);

  return (
    <div className="min-h-screen bg-black flex">
      <Sidebar />
      <main className="flex-1 flex flex-col items-center justify-center p-4 ml-56">
        <h1 className="text-3xl font-bold mb-8 text-[#DF5454] drop-shadow">Painel ADM Rede Phoenix</h1>
        {loading ? (
          <div className="text-white">Carregando...</div>
        ) : error ? (
          <div className="text-red-500">{error}</div>
        ) : (
          <div className="grid grid-cols-1 md:grid-cols-2 gap-8 w-full max-w-2xl">
            <motion.div
              initial={{ opacity: 0, y: 40, scale: 0.9 }}
              animate={{ opacity: 1, y: 0, scale: 1 }}
              transition={{ duration: 0.7, type: 'spring' }}
              className="bg-gray-900 rounded-lg shadow-lg p-8 flex flex-col items-center border-2 border-[#DF5454] animate-pulse"
            >
              <span className="text-5xl font-extrabold text-[#DF5454]">{playersCount}</span>
              <span className="text-lg text-white mt-2">Jogadores</span>
            </motion.div>
            <motion.div
              initial={{ opacity: 0, y: 40, scale: 0.9 }}
              animate={{ opacity: 1, y: 0, scale: 1 }}
              transition={{ duration: 0.7, type: 'spring', delay: 0.2 }}
              className="bg-gray-900 rounded-lg shadow-lg p-8 flex flex-col items-center border-2 border-blue-500 animate-pulse"
            >
              <span className="text-5xl font-extrabold text-blue-400">{staffCount}</span>
              <span className="text-lg text-white mt-2">Staff/Admins</span>
            </motion.div>
          </div>
        )}
      </main>
    </div>
  );
} 